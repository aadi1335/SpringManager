package com.aadi1335.ProductManager.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PageController {
    
    @GetMapping("/")
    public String LandingPage() {
        return "LandingPage";
    }

    @GetMapping("/login")
    public String LoginPage() {
        return "LoginPage";
    }

    @GetMapping("/register")
    public String RegisterPage() {
        return "RegisterPage";
    }
    
    @GetMapping("/home")
    public String HomePage(Model model) {
        model.addAttribute("pageTitle", "Home");
        model.addAttribute("class", "active");
        return "HomePage";
    }

    @GetMapping("/home/product")
    public String ProductPage(Model model) {
        model.addAttribute("pageTitle", "Product");
        model.addAttribute("class", "active");
        return "ProductPage";
    }

    @GetMapping("/home/order")
    public String OrderPage(Model model) {
        model.addAttribute("pageTitle", "Order");
        model.addAttribute("class", "active");
        return "OrderPage";
    }

    @GetMapping("/home/analytics")
    public String AnalyticsPage(Model model) {
        model.addAttribute("pageTitle", "Analytics");
        model.addAttribute("class", "active");
        return "AnalyticsPage";
    }

    @GetMapping("/home/setting/help")
    public String HelpPage(Model model) {
        model.addAttribute("pageTitle", "Help");
        model.addAttribute("class", "active");
        return "HelpPage";
    }

    @GetMapping("/home/setting/preference")
    public String PreferencePage(Model model) {
        model.addAttribute("pageTitle", "Preferences");
        model.addAttribute("class", "active");
        return "PreferencePage";
    }


    // page for uesr
    @GetMapping("/user/buy-item")
    public String ShoppingPage() {
        return "ShoppingPage";
    }
}
