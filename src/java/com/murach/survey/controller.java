package com.murach.survey;

import com.murach.survey.model.Survey;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

/**
 * Spring MVC controller cho form Survey.
 * - GET /survey  : hiển thị form
 * - POST /survey : nhận dữ liệu, kiểm tra phạm vi ngày sinh, rồi hiện thankyou
 * - GET /        : redirect sang /survey
 */
@Controller
public class controller {

    @GetMapping("/")
    public String root() {
        return "redirect:/survey";
    }

    @GetMapping("/survey")
    public String showForm(Model model) {
        model.addAttribute("survey", new Survey());
        return "survey";
    }

    @PostMapping("/survey")
    public String submit(@ModelAttribute("survey") Survey survey, Model model) {

        // --- Kiểm tra server-side cho ngày sinh (yyyy-MM-dd) ---
        try {
            // survey.getDob() lưu dạng chuỗi yyyy-MM-dd
            if (survey.getDob() == null || survey.getDob().trim().isEmpty()) {
                model.addAttribute("dateError", "Date of Birth is required.");
                return "survey";
            }

            java.time.LocalDate dob = java.time.LocalDate.parse(survey.getDob()); // yyyy-MM-dd
            java.time.LocalDate min = java.time.LocalDate.of(1900, 1, 1);
            java.time.LocalDate max = java.time.LocalDate.now(); // không cho ngày tương lai

            if (dob.isBefore(min) || dob.isAfter(max)) {
                model.addAttribute(
                    "dateError",
                    "Date of Birth must be between " + min + " and " + max + "."
                );
                return "survey";
            }
        } catch (Exception e) {
            // Sai định dạng, hoặc trình duyệt gửi không hợp lệ
            model.addAttribute("dateError", "Invalid date format (yyyy-MM-dd).");
            return "survey";
        }
        // --- Hết phần kiểm tra ngày sinh ---

        model.addAttribute("data", survey);
        return "thankyou";
    }
}
