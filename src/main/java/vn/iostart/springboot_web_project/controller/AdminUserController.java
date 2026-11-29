package vn.iostart.springboot_web_project.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.*;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iostart.springboot_web_project.entity.User;
import vn.iostart.springboot_web_project.service.UserService;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController {

    @Autowired
    private UserService userService;

    private boolean isNotAdmin(HttpSession session) {
        User acc = (User) session.getAttribute("account");
        return acc == null || acc.getRoleId() != 1;
    }

    @GetMapping({"", "/", "/searchpaginated"})
    public String search(ModelMap model,
                         HttpSession session,
                         @RequestParam(name = "keyword", required = false) String keyword,
                         @RequestParam("page") Optional<Integer> page,
                         @RequestParam("size") Optional<Integer> size) {
        if (isNotAdmin(session)) return "redirect:/login";

        int count = (int) userService.count();
        int currentPage = page.orElse(1);
        int pageSize = size.orElse(3);

        Pageable pageable = PageRequest.of(currentPage - 1, pageSize, Sort.by("username"));
        Page<User> resultPage;

        if (StringUtils.hasText(keyword)) {
            resultPage = userService.search(keyword, pageable);
            model.addAttribute("keyword", keyword);
        } else {
            resultPage = userService.findAll(pageable);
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

        model.addAttribute("userPage", resultPage);
        return "admin/user/list";
    }

    @GetMapping("/add")
    public String add(ModelMap model, HttpSession session) {
        if (isNotAdmin(session)) return "redirect:/login";
        User u = new User();
        u.setRoleId(2);
        model.addAttribute("user", u);
        return "admin/user/form";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable("id") Long id, ModelMap model, HttpSession session, RedirectAttributes ra) {
        if (isNotAdmin(session)) return "redirect:/login";
        Optional<User> opt = userService.findById(id);
        if (opt.isPresent()) {
            model.addAttribute("user", opt.get());
            return "admin/user/form";
        }
        ra.addFlashAttribute("message", "Không tìm thấy người dùng!");
        return "redirect:/admin/users/searchpaginated";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute("user") User user, HttpSession session, RedirectAttributes ra) {
        if (isNotAdmin(session)) return "redirect:/login";
        userService.save(user);
        ra.addFlashAttribute("message", "Lưu thông tin người dùng thành công!");
        return "redirect:/admin/users/searchpaginated";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id, HttpSession session, RedirectAttributes ra) {
        if (isNotAdmin(session)) return "redirect:/login";
        userService.deleteById(id);
        ra.addFlashAttribute("message", "Đã xóa người dùng!");
        return "redirect:/admin/users/searchpaginated";
    }
}