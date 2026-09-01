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
    public String HomePage() {
        return "HomePage";
    }

    @GetMapping("/home/product")
    public String ProductPage() {
        return "ProductPage";
    }

    @GetMapping("/home/order")
    public String OrderPage() {
        return "OrderPage";
    }

    @GetMapping("/home/analytics")
    public String AnalyticsPage() {
        return "AnalyticsPage";
    }

    @GetMapping("/home/setting/help")
    public String HelpPage() {
        return "HelpPage";
    }

    @GetMapping("/home/setting/preference")
    public String PreferencePage() {
        return "PreferencePage";
    }


    // page for uesr
    @GetMapping("/user/buy-item")
    public String ShoppingPage() {
        return "ShoppingPage";
    }
}
