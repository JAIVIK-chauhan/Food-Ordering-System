package model;

public interface Payment {
    String getMethod();

    boolean validate(String address);
}
