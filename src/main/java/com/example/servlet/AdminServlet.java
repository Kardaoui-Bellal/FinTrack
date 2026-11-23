package com.example.servlet;

import com.example.models.Role;
import com.example.models.Utilisateur;
import com.example.service.AdminService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    private final AdminService adminService = new AdminService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Utilisateur utilisateur = (Utilisateur) (session != null ? session.getAttribute("utilisateur") : null);

        if (utilisateur == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        if (utilisateur.getRole() != Role.ADMIN) {
            response.sendRedirect(request.getContextPath() + "/views/home.jsp");
            return;
        }

        request.setAttribute("utilisateurs", adminService.getTousLesUtilisateurs());
        request.setAttribute("totalUsers", adminService.compterUtilisateurs());
        request.setAttribute("totalComptes", adminService.compterComptes());
        request.setAttribute("totalTransactions", adminService.compterTransactions());

        request.getRequestDispatcher("/views/admin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Utilisateur admin = (Utilisateur) (session != null ? session.getAttribute("utilisateur") : null);

        if (admin == null || admin.getRole() != Role.ADMIN) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            String action = request.getParameter("action");
            Long userId = Long.parseLong(request.getParameter("userId"));

            if (userId.equals(admin.getId())) {
                response.sendRedirect(request.getContextPath() + "/admin?error=self");
                return;
            }

            if ("toggle".equals(action)) {
                adminService.basculerStatutUtilisateur(userId);
            } else if ("role".equals(action)) {
                Role role = Role.valueOf(request.getParameter("role"));
                adminService.changerRoleUtilisateur(userId, role);
            } else if ("delete".equals(action)) {
                adminService.supprimerUtilisateur(userId);
            }

            response.sendRedirect(request.getContextPath() + "/admin?success=1");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/admin?error=1");
        }
    }
}