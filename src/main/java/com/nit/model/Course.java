package com.nit.model;

public class Course
{
    private int id;

    private String courseName;

    private String duration;

    private double fees;

    private int totalSeats;

    private int availableSeats;

    private String eligibility;

    private String status;

    public Course()
    {

    }

    public Course(int id, String courseName, String duration, double fees,
                  int totalSeats, int availableSeats,
                  String eligibility, String status)
    {
        this.id = id;
        this.courseName = courseName;
        this.duration = duration;
        this.fees = fees;
        this.totalSeats = totalSeats;
        this.availableSeats = availableSeats;
        this.eligibility = eligibility;
        this.status = status;
    }

    public int getId()
    {
        return id;
    }

    public void setId(int id)
    {
        this.id = id;
    }

    public String getCourseName()
    {
        return courseName;
    }

    public void setCourseName(String courseName)
    {
        this.courseName = courseName;
    }

    public String getDuration()
    {
        return duration;
    }

    public void setDuration(String duration)
    {
        this.duration = duration;
    }

    public double getFees()
    {
        return fees;
    }

    public void setFees(double fees)
    {
        this.fees = fees;
    }

    public int getTotalSeats()
    {
        return totalSeats;
    }

    public void setTotalSeats(int totalSeats)
    {
        this.totalSeats = totalSeats;
    }

    public int getAvailableSeats()
    {
        return availableSeats;
    }

    public void setAvailableSeats(int availableSeats)
    {
        this.availableSeats = availableSeats;
    }

    public String getEligibility()
    {
        return eligibility;
    }

    public void setEligibility(String eligibility)
    {
        this.eligibility = eligibility;
    }

    public String getStatus()
    {
        return status;
    }

    public void setStatus(String status)
    {
        this.status = status;
    }

    @Override
    public String toString()
    {
        return "Course [id=" + id + ", courseName=" + courseName +
                ", duration=" + duration + ", fees=" + fees +
                ", totalSeats=" + totalSeats +
                ", availableSeats=" + availableSeats +
                ", eligibility=" + eligibility +
                ", status=" + status + "]";
    }
}