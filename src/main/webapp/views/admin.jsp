<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.models.Utilisateur" %>
<%@ page import="com.example.models.Role" %>
<%
    Utilisateur admin = (Utilisateur) session.getAttribute("utilisateur");
    if (admin == null || admin.getRole() != Role.ADMIN) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Utilisateur> utilisateurs = (List<Utilisateur>) request.getAttribute("utilisateurs");
    if (utilisateurs == null) {
        response.sendRedirect(request.getContextPath() + "/admin");
        return;
    }
    Long totalUsers = (Long) request.getAttribute("totalUsers");
    Long totalComptes = (Long) request.getAttribute("totalComptes");
    Long totalTransactions = (Long) request.getAttribute("totalTransactions");
%>
<!DOCTYPE html>
<html lang="fr" class="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Administration | FinTrack.JEE</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        body { font-family: 'Plus Jakarta Sans', sans-serif; background-color: #09090b; color: #fafafa; }
        .glass-card { background: rgba(24, 24, 27, 0.85); backdrop-filter: blur(12px); border: 1px solid rgba(255, 255, 255, 0.08); }
    </style>
</head>
<body class="min-h-screen flex flex-col bg-[#09090b] text-zinc-100">

    <header class="sticky top-0 z-50 glass-card border-b border-zinc-800/80">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 flex items-center justify-between">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-orange-600 to-amber-500 flex items-center justify-center shadow-lg">
                    <i data-lucide="shield" class="w-5 h-5 text-white"></i>
                </div>
                <div>
                    <span class="font-bold text-lg text-white">FinTrack<span class="text-orange-500">.ADMIN</span></span>
                </div>
            </div>

            <nav class="hidden md:flex items-center gap-1 bg-zinc-900/90 p-1 rounded-xl border border-zinc-800">
                <a href="<%= request.getContextPath() %>/admin" class="px-4 py-2 rounded-lg bg-orange-500 text-white text-sm font-semibold">Administration</a>
                <a href="<%= request.getContextPath() %>/views/home.jsp" class="px-4 py-2 rounded-lg text-zinc-400 hover:text-white text-sm font-medium transition">Mon Espace Budget</a>
            </nav>

            <a href="<%= request.getContextPath() %>/logout" class="bg-red-500/10 hover:bg-red-500 text-red-400 hover:text-white border border-red-500/20 px-3.5 py-2 rounded-xl text-xs font-semibold transition">Quitter</a>
        </div>
    </header>

    <main class="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div class="mb-8">
            <h1 class="text-3xl font-extrabold text-white">Panneau d'Administration</h1>
            <p class="text-zinc-400 text-sm mt-1">Supervision globale de la plateforme et gestion des comptes utilisateurs.</p>
        </div>

        <% if ("1".equals(request.getParameter("success"))) { %>
            <div class="mb-6 p-4 rounded-2xl bg-emerald-500/10 border border-emerald-500/30 text-emerald-300 text-sm">
                Action administrative exécutée avec succès !
            </div>
        <% } %>
        <% if ("self".equals(request.getParameter("error"))) { %>
            <div class="mb-6 p-4 rounded-2xl bg-amber-500/10 border border-amber-500/30 text-amber-300 text-sm">
                Vous ne pouvez pas modifier ou supprimer votre propre compte administrateur actif.
            </div>
        <% } %>
        <% if ("1".equals(request.getParameter("error"))) { %>
            <div class="mb-6 p-4 rounded-2xl bg-red-500/10 border border-red-500/30 text-red-300 text-sm">
                Erreur lors de l'opération administrative.
            </div>
        <% } %>

        <div class="grid grid-cols-1 sm:grid-cols-3 gap-6 mb-8">
            <div class="glass-card rounded-2xl p-6">
                <div class="flex items-center justify-between">
                    <span class="text-xs font-semibold uppercase text-zinc-400">Utilisateurs Inscrits</span>
                    <i data-lucide="users" class="w-5 h-5 text-orange-400"></i>
                </div>
                <p class="text-3xl font-extrabold text-white mt-3"><%= totalUsers != null ? totalUsers : 0 %></p>
            </div>

            <div class="glass-card rounded-2xl p-6">
                <div class="flex items-center justify-between">
                    <span class="text-xs font-semibold uppercase text-zinc-400">Comptes Financiers</span>
                    <i data-lucide="landmark" class="w-5 h-5 text-amber-400"></i>
                </div>
                <p class="text-3xl font-extrabold text-white mt-3"><%= totalComptes != null ? totalComptes : 0 %></p>
            </div>

            <div class="glass-card rounded-2xl p-6">
                <div class="flex items-center justify-between">
                    <span class="text-xs font-semibold uppercase text-zinc-400">Total Transactions</span>
                    <i data-lucide="activity" class="w-5 h-5 text-emerald-400"></i>
                </div>
                <p class="text-3xl font-extrabold text-white mt-3"><%= totalTransactions != null ? totalTransactions : 0 %></p>
            </div>
        </div>

        <div class="glass-card rounded-3xl p-6">
            <h2 class="text-lg font-bold text-white mb-5">Gestion des Utilisateurs</h2>
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="border-b border-zinc-800 text-xs uppercase text-zinc-400">
                            <th class="py-3 px-4">ID</th>
                            <th class="py-3 px-4">Nom</th>
                            <th class="py-3 px-4">Email</th>
                            <th class="py-3 px-4">Rôle</th>
                            <th class="py-3 px-4">Statut</th>
                            <th class="py-3 px-4 text-right">Actions</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-zinc-800/70 text-sm">
                        <% for (Utilisateur u : utilisateurs) {
                            boolean isAdmin = (u.getRole() == Role.ADMIN);
                        %>
                        <tr class="hover:bg-zinc-900/60 transition">
                            <td class="py-3.5 px-4 font-mono text-orange-400 font-bold">#<%= u.getId() %></td>
                            <td class="py-3.5 px-4 font-semibold text-white"><%= u.getNom() %></td>
                            <td class="py-3.5 px-4 text-zinc-300"><%= u.getEmail() %></td>
                            <td class="py-3.5 px-4">
                                <span class="px-2.5 py-1 rounded-full text-xs font-bold <%= isAdmin ? "bg-orange-500/20 text-orange-400 border border-orange-500/30" : "bg-zinc-800 text-zinc-300 border border-zinc-700" %>">
                                    <%= u.getRole() != null ? u.getRole().name() : "USER" %>
                                </span>
                            </td>
                            <td class="py-3.5 px-4">
                                <% if (u.isActif()) { %>
                                    <span class="px-2.5 py-1 rounded-full text-xs font-semibold bg-emerald-500/15 text-emerald-400 border border-emerald-500/20">Actif</span>
                                <% } else { %>
                                    <span class="px-2.5 py-1 rounded-full text-xs font-semibold bg-red-500/15 text-red-400 border border-red-500/20">Désactivé</span>
                                <% } %>
                            </td>
                            <td class="py-3.5 px-4 text-right">
                                <% if (!u.getId().equals(admin.getId())) { %>
                                <div class="inline-flex items-center gap-2">
                                    <form action="<%= request.getContextPath() %>/admin" method="POST" class="inline">
                                        <input type="hidden" name="action" value="toggle">
                                        <input type="hidden" name="userId" value="<%= u.getId() %>">
                                        <button type="submit" class="px-3 py-1.5 rounded-lg text-xs font-semibold bg-zinc-800 hover:bg-zinc-700 text-zinc-200 border border-zinc-700 transition">
                                            <%= u.isActif() ? "Bloquer" : "Activer" %>
                                        </button>
                                    </form>

                                    <form action="<%= request.getContextPath() %>/admin" method="POST" class="inline">
                                        <input type="hidden" name="action" value="role">
                                        <input type="hidden" name="userId" value="<%= u.getId() %>">
                                        <input type="hidden" name="role" value="<%= isAdmin ? "USER" : "ADMIN" %>">
                                        <button type="submit" class="px-3 py-1.5 rounded-lg text-xs font-semibold bg-amber-500/15 hover:bg-amber-500/25 text-amber-300 border border-amber-500/30 transition">
                                            <%= isAdmin ? "Rétrograder User" : "Promouvoir Admin" %>
                                        </button>
                                    </form>

                                    <form action="<%= request.getContextPath() %>/admin" method="POST" class="inline">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="userId" value="<%= u.getId() %>">
                                        <button type="submit" class="px-3 py-1.5 rounded-lg text-xs font-semibold bg-red-500/15 hover:bg-red-500 text-red-400 hover:text-white border border-red-500/25 transition">
                                            Supprimer
                                        </button>
                                    </form>
                                </div>
                                <% } else { %>
                                    <span class="text-xs text-zinc-500 italic">Session actuelle</span>
                                <% } %>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <script>lucide.createIcons();</script>
</body>
</html>