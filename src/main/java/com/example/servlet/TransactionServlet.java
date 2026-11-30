package com.example.servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDate;

import com.example.models.ModePaiement;
import com.example.models.Utilisateur;
import com.example.service.BudgetService;
import com.example.service.TransactionService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/expenses/ajouter")
public class TransactionServlet extends HttpServlet {

    private final TransactionService transactionService = new TransactionService();
    private final BudgetService budgetService = new BudgetService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession httpSession = request.getSession(false);
        Utilisateur utilisateur = (Utilisateur) (httpSession != null ? httpSession.getAttribute("utilisateur") : null);

        if (utilisateur == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            BigDecimal montant = new BigDecimal(request.getParameter("montant"));
            Long categorieId = Long.parseLong(request.getParameter("categorieId"));
            Long compteId = Long.parseLong(request.getParameter("compteId"));
            String description = request.getParameter("description");
            ModePaiement modePaiement = ModePaiement.valueOf(request.getParameter("modePaiement"));
            LocalDate date = LocalDate.parse(request.getParameter("date"));

            transactionService.ajouterDepense(montant, categorieId, compteId,
                    utilisateur.getId(), modePaiement, description, date);

            budgetService.verifierBudget(categorieId, date.getMonthValue(), date.getYear(), utilisateur.getId());

            response.sendRedirect(request.getContextPath() + "/views/home.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/views/home.jsp?error=1");
        }
    }
}
