package org.example.session02.bai02.model;

public class StudentReport {
    private final String studentId;
    private final String studentName;
    private final String subject;
    private final double score;

    public StudentReport(String studentId, String studentName, String subject, double score) {
        this.studentId = studentId;
        this.studentName = studentName;
        this.subject = subject;
        this.score = score;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getStudentName() {
        return studentName;
    }

    public String getSubject() {
        return subject;
    }

    public double getScore() {
        return score;
    }
}

