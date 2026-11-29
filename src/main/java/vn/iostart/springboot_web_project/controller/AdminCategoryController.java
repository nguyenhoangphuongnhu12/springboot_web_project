package vn.iostart.springboot_web_project.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.*;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iostart.springboot_web_project.entity.Category;
import vn.iostart.springboot_web_project.entity.User;
import vn.iostart.springboot_web_project.service.CategoryService;

import java.io.IOException;
import java.nio.file.*;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

@Controller
@RequestMapping("/admin/categories")
public class AdminCategoryController {

    @Autowired
    private CategoryService categoryService;

    private boolean isNotAdmin(HttpSession session) {
        User acc = (User) session.getAttribute("account");
        return acc == null || acc.getRoleId() != 1;
    }

    @GetMapping({"", "/", "/searchpaginated"})
    public String search(ModelMap model,
                         HttpSession session,
                         @RequestParam(name = "name", required = false) String name,
                         @RequestParam("page") Optional<Integer> page,
                         @RequestParam("size") Optional<Integer> size) {
        if (isNotAdmin(session)) return "redirect:/login";

        int count = (int) categoryService.count();
        int currentPage = page.orElse(1);
        int pageSize = size.orElse(3);

        Pageable pageable = PageRequest.of(currentPage - 1, pageSize, Sort.by("name"));
        Page<Category> resultPage;

        if (StringUtils.hasText(name)) {
            resultPage = categoryService.findByNameContaining(name, pageable);
            model.addAttribute("name", name);
        } else {
            resultPage = categoryService.findAll(pageable);
        }

        int totalPages = resultPage.getTotalPages();
        if (totalPages > 0) {
            int start = Math.max(1, currentPage - 2);
            int end = Math.min(currentPage + 2, totalPages);
            if (totalPages > count) {
                if (end == totalPages) start = end - count;
                else if (start == 1) end = start + count;
            }
            List<Integer> pageNumbers = IntStream.rangeClosed(start, end)
                    .boxed()
                    .collect(Collectors.toList());
            model.addAttribute("pageNumbers", pageNumbers);
        }

        model.addAttribute("categoryPage", resultPage);
        return "admin/category/list";
    }

    @GetMapping("/add")
    public String add(ModelMap model, HttpSession session) {
        if (isNotAdmin(session)) return "redirect:/login";
        model.addAttribute("category", new Category());
        return "admin/category/form";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, ModelMap model, HttpSession session, RedirectAttributes ra) {
        if (isNotAdmin(session)) return "redirect:/login";
        Optional<Category> opt = categoryService.findById(id);
        if (opt.isPresent()) {
            model.addAttribute("category", opt.get());
            return "admin/category/form";
        }
        ra.addFlashAttribute("message", "Không tìm thấy danh mục!");
        return "redirect:/admin/categories/searchpaginated";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute("category") Category category,
                       @RequestParam("imageFile") MultipartFile imageFile,
                       HttpSession session,
                       RedirectAttributes ra) throws IOException {
        if (isNotAdmin(session)) return "redirect:/login";

        if (!imageFile.isEmpty()) {
            // Tạo thư mục uploads ở gốc project nếu chưa có
            Path uploadDir = Paths.get("uploads");
            if (!Files.exists(uploadDir)) {
                Files.createDirectories(uploadDir);
            }
            // Đặt tên file ngẫu nhiên tránh trùng lặp
            String fileName = UUID.randomUUID() + "_" + imageFile.getOriginalFilename();
            Files.copy(imageFile.getInputStream(), uploadDir.resolve(fileName), StandardCopyOption.REPLACE_EXISTING);
            category.setImages(fileName);
        } else if (category.getId() != null) {
            // Nếu sửa mà không chọn ảnh mới thì giữ lại ảnh cũ
            categoryService.findById(category.getId())
                    .ifPresent(old -> category.setImages(old.getImages()));
        }

        categoryService.save(category);
        ra.addFlashAttribute("message", "Lưu danh mục thành công!");
        return "redirect:/admin/categories/searchpaginated";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id, HttpSession session, RedirectAttributes ra) {
        if (isNotAdmin(session)) return "redirect:/login";
        categoryService.deleteById(id);
        ra.addFlashAttribute("message", "Đã xóa danh mục!");
        return "redirect:/admin/categories/searchpaginated";
    }
}