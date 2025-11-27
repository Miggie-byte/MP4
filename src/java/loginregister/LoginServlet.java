package loginregister;

import java.io.IOException;
import java.util.HashMap;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {

    private HashMap<String, String> accounts;  // username -> password
    private HashMap<String, Integer> userIds;  // username -> userId

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        accounts = new HashMap<>();
        userIds = new HashMap<>();

        // Load admin account from init params
        String adminUser = config.getInitParameter("username");
        String adminPass = config.getInitParameter("password");

        if (adminUser != null && adminPass != null) {
            accounts.put(adminUser, adminPass);
            userIds.put(adminUser, 1);
        }

        // Add other hardcoded accounts
        accounts.put("joshua", "12345");
        accounts.put("norie", "hello123");
        accounts.put("user1", "user1pass");

        userIds.put("joshua", 2);
        userIds.put("norie", 3);
        userIds.put("user1", 4);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String user = request.getParameter("username");
        String password = request.getParameter("password");

        if (accounts.containsKey(user) && accounts.get(user).equals(password)) {
            Integer uid = userIds.get(user);

            HttpSession session = request.getSession();
            session.setAttribute("username", user);
            session.setAttribute("userId", uid);

            if (user.equals("admin")) {
                response.sendRedirect(request.getContextPath() + "/welcomepages/welcome_admin.jsp");
            } else {
                response.sendRedirect(request.getContextPath() + "/welcomepages/welcome_user.jsp");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/errorpages/error.jsp");
        }
    }
}
