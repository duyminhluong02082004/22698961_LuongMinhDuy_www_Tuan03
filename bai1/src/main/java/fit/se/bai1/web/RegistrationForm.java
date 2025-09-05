package fit.se.bai1.web;

import fit.se.bai1.entities.Student;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@WebServlet("/registration-form")
public class RegistrationForm extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // UTF-8 để nhập tiếng Việt (ví dụ: Lương Minh Duy)
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // Lấy dữ liệu từ form (tên biến đúng như đề)
        String fname = request.getParameter("txtName");
        String lname = request.getParameter("txtLName");
        String day   = request.getParameter("day");
        String month = request.getParameter("month");
        String year  = request.getParameter("year");
        String email = request.getParameter("txtEmail");
        String mobileNumber = request.getParameter("txtMobileNumber");
        String gender = request.getParameter("gender");
        String address = request.getParameter("txtAddress");
        String city = request.getParameter("txtCity");
        String pinCode = request.getParameter("txtPinCode");
        String state = request.getParameter("txtState");
        String country = request.getParameter("txtCountry");

        // Checkbox có thể chọn nhiều → dùng getParameterValues
        String[] hobbiesArr = request.getParameterValues("chkHobbies");
        String hobbyOther = request.getParameter("txtHobbyOther");

        List<String> hobbies = new ArrayList<>();
        if (hobbiesArr != null) hobbies.addAll(Arrays.asList(hobbiesArr));
        if (hobbyOther != null && !hobbyOther.isBlank()) hobbies.add(hobbyOther.trim());

        String course = request.getParameter("txtCourse");
        String birthdate = String.format("%s-%s-%s", day, month, year);

        // Set data vào Student (JavaBean)
        Student sv = new Student();
        sv.setFirstName(fname);
        sv.setLastName(lname);
        sv.setBirthday(birthdate);
        sv.setEmail(email);
        sv.setMobileNumber(mobileNumber);
        sv.setGender(gender);
        sv.setAddress(address);
        sv.setCity(city);
        sv.setPinCode(pinCode);
        sv.setState(state);
        sv.setCountry(country);
        sv.setHobbies(hobbies);
        sv.setCourse(course);

        // Đặt object vào request scope
        request.setAttribute("student", sv);

        // Forward đến JSP kết quả
        RequestDispatcher rd = request.getRequestDispatcher("/result-form.jsp");
        rd.forward(request, response);
    }

    // Cho phép submit POST nếu bạn đổi method trong form
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doGet(req, resp);
    }
}

