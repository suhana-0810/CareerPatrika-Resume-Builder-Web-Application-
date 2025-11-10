package com.careerpatrika.model;

import java.util.List;

public class ResumeData {
    private String name;
    private String email;
    private String contact;
    private String education;
    private String experience;
    private List<String> skills;
    private String achievements;

    // Constructors
    public ResumeData() {}

    public ResumeData(String name, String email, String contact, String education,
                      String experience, List<String> skills, String achievements) {
        this.name = name;
        this.email = email;
        this.contact = contact;
        this.education = education;
        this.experience = experience;
        this.skills = skills;
        this.achievements = achievements;
    }

    // Getters and Setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }

    public String getEducation() { return education; }
    public void setEducation(String education) { this.education = education; }

    public String getExperience() { return experience; }
    public void setExperience(String experience) { this.experience = experience; }

    public List<String> getSkills() { return skills; }
    public void setSkills(List<String> skills) { this.skills = skills; }

    public String getAchievements() { return achievements; }
    public void setAchievements(String achievements) { this.achievements = achievements; }
}
