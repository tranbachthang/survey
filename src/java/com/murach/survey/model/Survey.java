package com.murach.survey.model;

public class Survey {
    private String firstName;
    private String lastName;
    private String email;
    private String dob;
    private String heardFrom;
    private boolean likeNewReleases;
    private boolean likeEmailAnnouncements;
    private String contactMethod;

    public Survey() {}

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }
    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getDob() { return dob; }
    public void setDob(String dob) { this.dob = dob; }
    public String getHeardFrom() { return heardFrom; }
    public void setHeardFrom(String heardFrom) { this.heardFrom = heardFrom; }
    public boolean isLikeNewReleases() { return likeNewReleases; }
    public void setLikeNewReleases(boolean likeNewReleases) { this.likeNewReleases = likeNewReleases; }
    public boolean isLikeEmailAnnouncements() { return likeEmailAnnouncements; }
    public void setLikeEmailAnnouncements(boolean likeEmailAnnouncements) { this.likeEmailAnnouncements = likeEmailAnnouncements; }
    public String getContactMethod() { return contactMethod; }
    public void setContactMethod(String contactMethod) { this.contactMethod = contactMethod; }
}
