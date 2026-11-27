<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
    <%@ page import="java.util.Locale" %>
        <%@ page import="java.math.BigDecimal" %>
            <%@ page import="java.time.LocalDate" %>
<%@ page import="com.example.models.Utilisateur" %>
<%@ page import="com.example.models.Role" %>
    <%@ page import="com.example.models.Compte" %>
        <%@ page import="com.example.models.Categorie" %>
            <%@ page import="com.example.models.Alerte" %>
                <%@ page import="com.example.service.CompteService" %>
                    <%@ page import="com.example.service.CategorieService" %>
                        <%@ page import="com.example.service.BudgetService" %>
<%
    Utilisateur utilisateur = (Utilisateur) session.getAttribute("utilisateur");
    if (utilisateur == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    String nomAffiche = (utilisateur.getNom() != null && !utilisateur.getNom().isEmpty())
            ? utilisateur.getNom()
            : utilisateur.getEmail();
    String dateAujourdhui = LocalDate.now().toString();

    CompteService compteService = new CompteService();
    CategorieService categorieService = new CategorieService();
    BudgetService budgetService = new BudgetService();

    List<Compte> comptes = compteService.getComptesParUtilisateur(utilisateur.getId());
    List<Categorie> categories = categorieService.getCategoriesParUtilisateur(utilisateur.getId());
    List<Alerte> alertes = budgetService.getAlertesParUtilisateur(utilisateur.getId());

    BigDecimal soldeTotal = BigDecimal.ZERO;
    if (comptes != null) {
        for (Compte c : comptes) {
            if (c.getSolde() != null) {
                soldeTotal = soldeTotal.add(c.getSolde());
            }
        }
    }

    int nbAlertesNonLues = 0;
    if (alertes != null) {
        for (Alerte a : alertes) {
            if (!a.isLue()) {
                nbAlertesNonLues++;
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="fr" class="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de Bord | FinTrack.JEE</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background-color: #09090b;
            color: #fafafa;
        }
        .glass-card {
            background: rgba(24, 24, 27, 0.85);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.08);
        }
        .orange-glow:hover {
            box-shadow: 0 0 25px rgba(249, 115, 22, 0.18);
            border-color: rgba(249, 115, 22, 0.4);
        }
    </style>
</head>
<body class="min-h-screen flex flex-col bg-[#09090b] text-zinc-100 selection:bg-orange-500 selection:text-white">

    <header class="sticky top-0 z-50 glass-card border-b border-zinc-800/80">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 flex items-center justify-between">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-orange-600 to-amber-500 flex items-center justify-center shadow-lg shadow-orange-500/20">
                    <i data-lucide="wallet" class="w-5 h-5 text-white"></i>
                </div>
                <div>
                    <span class="font-bold text-lg tracking-tight text-white">FinTrack<span class="text-orange-500">.JEE</span></span>
                    <span class="hidden sm:inline-block text-[11px] bg-zinc-800 text-zinc-400 px-2 py-0.5 rounded-full ml-2">ENSA Agadir</span>
                </div>
            </div>

            <nav class="hidden md:flex items-center gap-1 bg-zinc-900/90 p-1 rounded-xl border border-zinc-800">
                <a href="<%= request.getContextPath() %>/views/home.jsp" class="flex items-center gap-2 px-4 py-2 rounded-lg bg-orange-500 text-white text-sm font-semibold shadow-sm">
                    <i data-lucide="layout-dashboard" class="w-4 h-4"></i> Tableau de bord
                </a>
                <a href="<%= request.getContextPath() %>/comptes" class="flex items-center gap-2 px-4 py-2 rounded-lg text-zinc-400 hover:text-white hover:bg-zinc-800/60 text-sm font-medium transition">
                    <i data-lucide="landmark" class="w-4 h-4"></i> Comptes
                </a>
                <a href="<%= request.getContextPath() %>/categories" class="flex items-center gap-2 px-4 py-2 rounded-lg text-zinc-400 hover:text-white hover:bg-zinc-800/60 text-sm font-medium transition">
                    <i data-lucide="tag" class="w-4 h-4"></i> Catégories
                </a>
                <a href="<%= request.getContextPath() %>/budgets" class="flex items-center gap-2 px-4 py-2 rounded-lg text-zinc-400 hover:text-white hover:bg-zinc-800/60 text-sm font-medium transition">
                    <i data-lucide="pie-chart" class="w-4 h-4"></i> Budgets & Alertes
                </a>
                <a href="<%= request.getContextPath() %>/revenus" class="flex items-center gap-2 px-4 py-2 rounded-lg text-zinc-400 hover:text-white hover:bg-zinc-800/60 text-sm font-medium transition">
                    <i data-lucide="arrow-left-right" class="w-4 h-4"></i> Transactions
                </a>
                <% if (utilisateur.getRole()==Role.ADMIN) { %>
                    <a href="<%= request.getContextPath() %>/admin"
                        class="flex items-center gap-2 px-4 py-2 rounded-lg text-amber-400 hover:text-white hover:bg-amber-500/20 text-sm font-semibold transition">
                        <i data-lucide="shield" class="w-4 h-4"></i> Admin
                    </a>
                    <% } %>
            </nav>

            <div class="flex items-center gap-3">
                <div class="hidden sm:flex items-center gap-2 bg-zinc-900 px-3 py-1.5 rounded-full border border-zinc-800">
                    <div class="w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></div>
                    <span class="text-xs font-medium text-zinc-300"><%= nomAffiche %></span>
                </div>
                <a href="<%= request.getContextPath() %>/logout" class="flex items-center gap-1.5 bg-red-500/10 hover:bg-red-500 text-red-400 hover:text-white border border-red-500/20 px-3.5 py-2 rounded-xl text-xs font-semibold transition duration-200">
                    <i data-lucide="log-out" class="w-4 h-4"></i>
                    <span>Quitter</span>
                </a>
            </div>
        </div>
    </header>

    <main class="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 py-8">

        <div class="relative overflow-hidden rounded-3xl bg-gradient-to-r from-zinc-900 via-zinc-900 to-orange-950/30 border border-zinc-800 p-6 sm:p-8 mb-8">
            <div class="relative z-10 flex flex-col md:flex-row md:items-center md:justify-between gap-4">
                <div>
                    <span class="inline-flex items-center gap-1.5 text-xs font-semibold uppercase tracking-wider text-orange-400 bg-orange-500/10 border border-orange-500/20 px-3 py-1 rounded-full mb-3">
                        <i data-lucide="sparkles" class="w-3.5 h-3.5"></i> Espace Financier Personnel
                    </span>
                    <h1 class="text-2xl sm:text-4xl font-extrabold text-white tracking-tight">
                        Bonjour, <span class="text-transparent bg-clip-text bg-gradient-to-r from-orange-400 to-amber-300">
                            <%= nomAffiche %>
                        </span>
                    </h1>
                    <p class="text-zinc-400 text-sm sm:text-base mt-1.5 max-w-2xl">
                        Visualisez l'état de vos comptes existants, enregistrez vos opérations en un clic et surveillez vos plafonds mensuels.
                    </p>
                </div>
                <div class="flex flex-wrap gap-3">
                    <a href="<%= request.getContextPath() %>/comptes" class="inline-flex items-center gap-2 bg-zinc-800 hover:bg-zinc-700 text-white px-4 py-2.5 rounded-xl text-sm font-semibold border border-zinc-700 transition">
                        <i data-lucide="plus-circle" class="w-4 h-4 text-orange-400"></i> Gérer mes comptes
                    </a>
                    <a href="<%= request.getContextPath() %>/categories" class="inline-flex items-center gap-2 bg-zinc-800 hover:bg-zinc-700 text-white px-4 py-2.5 rounded-xl text-sm font-semibold border border-zinc-700 transition">
                        <i data-lucide="tag" class="w-4 h-4 text-amber-400"></i> Mes catégories
                    </a>
                </div>
            </div>
            <div class="absolute -right-16 -top-16 w-64 h-64 bg-orange-500/10 rounded-full blur-3xl pointer-events-none"></div>
        </div>

        <% if ("1".equals(request.getParameter("success"))) { %>
            <div class="mb-6 p-4 rounded-2xl bg-emerald-500/10 border border-emerald-500/30 flex items-center gap-3 text-emerald-300 shadow-lg">
                <div class="p-2 bg-emerald-500/20 rounded-xl">
                    <i data-lucide="check-circle-2" class="w-5 h-5 text-emerald-400"></i>
                </div>
                <div>
                    <h4 class="font-semibold text-sm">Transaction enregistrée avec succès !</h4>
                    <p class="text-xs text-emerald-400/80">Le solde du compte sélectionné et le suivi budgétaire ont été mis à jour.</p>
                </div>
            </div>
        <% } %>
        <% if ("1".equals(request.getParameter("error"))) { %>
            <div class="mb-6 p-4 rounded-2xl bg-red-500/10 border border-red-500/30 flex items-center gap-3 text-red-300 shadow-lg">
                <div class="p-2 bg-red-500/20 rounded-xl">
                    <i data-lucide="alert-triangle" class="w-5 h-5 text-red-400"></i>
                </div>
                <div>
                    <h4 class="font-semibold text-sm">Échec de l'enregistrement</h4>
                    <p class="text-xs text-red-400/80">Assurez-vous d'avoir créé au moins un compte et une catégorie avant d'ajouter une
                        opération.</p>
                </div>
            </div>
        <% } %>

        <div class="grid grid-cols-1 lg:grid-cols-12 gap-8">

            <div class="lg:col-span-5">
                <div class="glass-card rounded-3xl p-6 sm:p-7 orange-glow transition duration-300">
                    <div class="flex items-center justify-between mb-6">
                        <div class="flex items-center gap-3">
                            <div class="w-10 h-10 rounded-xl bg-orange-500/15 border border-orange-500/30 flex items-center justify-center text-orange-400">
                                <i data-lucide="trending-down" class="w-5 h-5"></i>
                            </div>
                            <div>
                                <h2 class="text-lg font-bold text-white">Nouvelle Dépense</h2>
                                <p class="text-xs text-zinc-400">Sélection automatique sans saisie d'ID</p>
                            </div>
                        </div>
                        <span class="text-xs font-mono text-orange-400 bg-orange-500/10 px-2.5 py-1 rounded-lg border border-orange-500/20">MAD</span>
                    </div>

                    <form action="<%= request.getContextPath() %>/expenses/ajouter" method="post" class="space-y-4">
                        <div>
                            <label class="block text-xs font-semibold uppercase tracking-wider text-zinc-400 mb-1.5">Montant de l'opération *</label>
                            <div class="relative">
                                <input type="number" step="0.01" min="0.01" name="montant" required placeholder="0.00"
                                    class="w-full bg-zinc-900/90 border border-zinc-700/80 text-white text-lg font-bold px-4 py-3 rounded-xl focus:ring-2 focus:ring-orange-500 focus:border-orange-500 focus:outline-none transition placeholder:text-zinc-600">
                                <span class="absolute right-4 top-3.5 text-sm font-semibold text-zinc-500">DH</span>
                            </div>
                        </div>

                        <div>
                            <label class="block text-xs font-semibold uppercase tracking-wider text-zinc-400 mb-1.5">Compte à débiter *</label>
                            <select name="compteId" required
                                class="w-full bg-zinc-900/90 border border-zinc-700/80 text-white px-3.5 py-2.5 rounded-xl text-sm focus:ring-2 focus:ring-orange-500 focus:border-orange-500 focus:outline-none transition">
                                <% if (comptes !=null && !comptes.isEmpty()) { for (Compte c : comptes) { %>
                                    <option value="<%= c.getId() %>">
                                        <%= c.getNom() %> — Solde : <%= String.format("%.2f", c.getSolde()) %>
                                                <%= c.getDevise() %>
                                    </option>
                                    <% } } else { %>
                                        <option value="" disabled selected>Aucun compte disponible (créez un compte d'abord)</option>
                                        <% } %>
                            </select>
                        </div>

                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                            <div>
                                <label class="block text-xs font-semibold uppercase tracking-wider text-zinc-400 mb-1.5">Catégorie *</label>
                                <select name="categorieId" required
                                    class="w-full bg-zinc-900/90 border border-zinc-700/80 text-white px-3.5 py-2.5 rounded-xl text-sm focus:ring-2 focus:ring-orange-500 focus:border-orange-500 focus:outline-none transition">
                                    <% if (categories !=null && !categories.isEmpty()) { for (Categorie cat : categories) { if (cat.getType() !=null
                                        && "DEPENSE" .equals(cat.getType().name())) { %>
                                        <option value="<%= cat.getId() %>">
                                            <%= cat.getNom() %>
                                        </option>
                                        <% } } } else { %>
                                            <option value="" disabled selected>Aucune catégorie</option>
                                            <% } %>
                                </select>
                            </div>

                            <div>
                                <label class="block text-xs font-semibold uppercase tracking-wider text-zinc-400 mb-1.5">Paiement</label>
                                <select name="modePaiement"
                                    class="w-full bg-zinc-900/90 border border-zinc-700/80 text-white px-3.5 py-2.5 rounded-xl text-sm focus:ring-2 focus:ring-orange-500 focus:border-orange-500 focus:outline-none transition">
                                    <option value="ESPECES">Espèces</option>
                                    <option value="CARTE">Carte Bancaire</option>
                                    <option value="VIREMENT">Virement</option>
                                    <option value="CHEQUE">Chèque</option>
                                </select>
                            </div>
                        </div>

                        <div>
                            <label class="block text-xs font-semibold uppercase tracking-wider text-zinc-400 mb-1.5">Date de transaction *</label>
                            <input type="date" name="date" value="<%= dateAujourdhui %>" required
                                class="w-full bg-zinc-900/90 border border-zinc-700/80 text-white px-4 py-2.5 rounded-xl text-sm focus:ring-2 focus:ring-orange-500 focus:border-orange-500 focus:outline-none transition">
                        </div>

                        <div>
                            <label class="block text-xs font-semibold uppercase tracking-wider text-zinc-400 mb-1.5">Description</label>
                            <input type="text" name="description" placeholder="Ex: Courses Marjane, Facture Wi-Fi..."
                                class="w-full bg-zinc-900/90 border border-zinc-700/80 text-white px-4 py-2.5 rounded-xl text-sm focus:ring-2 focus:ring-orange-500 focus:border-orange-500 focus:outline-none transition placeholder:text-zinc-600">
                        </div>

                        <button type="submit"
                            class="w-full mt-2 bg-gradient-to-r from-orange-600 to-amber-500 hover:from-orange-500 hover:to-amber-400 text-white font-bold py-3.5 px-6 rounded-xl shadow-lg shadow-orange-600/25 flex items-center justify-center gap-2 transition duration-200 cursor-pointer">
                            <i data-lucide="plus" class="w-5 h-5"></i>
                            <span>Enregistrer la dépense</span>
                        </button>
                    </form>
                </div>
            </div>

            <div class="lg:col-span-7 space-y-6">

                <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                    <div class="glass-card rounded-2xl p-5 border-l-4 border-l-emerald-500">
                        <div class="flex items-center justify-between text-zinc-400 text-xs font-semibold uppercase">
                            <span>Solde Total</span>
                            <i data-lucide="wallet" class="w-4 h-4 text-emerald-400"></i>
                        </div>
                        <p class="text-2xl font-extrabold text-white mt-2">
                            <%= String.format("%.2f", soldeTotal) %> <span class="text-xs font-semibold text-emerald-400">MAD</span>
                        </p>
                        <p class="text-[11px] text-zinc-500 mt-1">Cumul de tous vos comptes</p>
                        </div>

                    <div class="glass-card rounded-2xl p-5 border-l-4 border-l-orange-500">
                        <div class="flex items-center justify-between text-zinc-400 text-xs font-semibold uppercase">
                            <span>Comptes Actifs</span>
                            <i data-lucide="landmark" class="w-4 h-4 text-orange-400"></i>
                        </div>
                        <p class="text-2xl font-extrabold text-white mt-2">
                            <%= comptes !=null ? comptes.size() : 0 %>
                        </p>
                        <p class="text-[11px] text-zinc-500 mt-1">
                            <%= categories !=null ? categories.size() : 0 %> catégorie(s) configurée(s)
                        </p>
                        </div>

                    <a href="<%= request.getContextPath() %>/budgets"
                        class="glass-card rounded-2xl p-5 border-l-4 border-l-amber-500 orange-glow transition">
                        <div class="flex items-center justify-between text-zinc-400 text-xs font-semibold uppercase">
                            <span>Alertes Actives</span>
                            <i data-lucide="bell-ring" class="w-4 h-4 text-amber-400"></i>
                        </div>
                        <p class="text-2xl font-extrabold text-white mt-2">
                            <%= nbAlertesNonLues %>
                        </p>
                        <p class="text-[11px] text-amber-400/80 mt-1">Voir les plafonds budgétaires</p>
                    </a>
                </div>

                <div class="glass-card rounded-3xl p-6 sm:p-7">
                    <div class="flex items-center justify-between mb-5">
                        <div class="flex items-center gap-2.5">
                            <i data-lucide="bar-chart-3" class="w-5 h-5 text-orange-400"></i>
                            <h3 class="text-lg font-bold text-white">Analyse Rapide de vos Comptes</h3>
                        </div>
                        <a href="<%= request.getContextPath() %>/comptes" class="text-xs font-semibold text-orange-400 hover:underline">+
                            Nouveau compte</a>
                    </div>

                    <% if (comptes !=null && !comptes.isEmpty()) { %>
                        <div class="space-y-4">
                            <% for (Compte c : comptes) { double pct=0; if (soldeTotal.compareTo(BigDecimal.ZERO)> 0 && c.getSolde() !=
                                null) {
                                pct = (c.getSolde().doubleValue() / soldeTotal.doubleValue()) * 100.0;
                                if (pct < 0) pct=0; if (pct> 100) pct = 100;
                                    }
                                    boolean positif = (c.getSolde() != null && c.getSolde().compareTo(BigDecimal.ZERO) >= 0);
                                    String couleurSolde = positif ? "text-emerald-400" : "text-red-400";
                                    String soldeFormate = String.format("%.2f", c.getSolde()) + " " + c.getDevise();
                                    String pctFormate = String.format("%.1f", pct) + "% du total";
                                    String largeurBarre = String.format(Locale.US, "%.1f", pct) + "%";
                                    %>
                                    <div class="p-4 rounded-2xl bg-zinc-900/80 border border-zinc-800/90">
                                        <div class="flex items-center justify-between mb-2">
                                            <div class="flex items-center gap-3">
                                                <div
                                                    class="w-9 h-9 rounded-xl bg-orange-500/10 border border-orange-500/20 flex items-center justify-center text-orange-400">
                                                    <i data-lucide="credit-card" class="w-4 h-4"></i>
                                                </div>
                                        <div>
                                            <h4 class="font-bold text-sm text-white">
                                                <%= c.getNom() %>
                                            </h4>
                                            <p class="text-[11px] text-zinc-500">Solde initial : <%= String.format("%.2f", c.getSoldeInitial()) %>
                                                    <%= c.getDevise() %>
                                            </p>
                                        </div>
                                    </div>
                                    <div class="text-right">
                                        <span class="text-base font-extrabold <%= couleurSolde %>">
                                            <%= soldeFormate %>
                                        </span>
                                        <p class="text-[11px] text-zinc-400">
                                            <%= pctFormate %>
                                        </p>
                                    </div>
                                </div>
                                <div class="w-full h-2 bg-zinc-800 rounded-full overflow-hidden">
                                    <div class="h-full bg-gradient-to-r from-orange-600 to-amber-400 rounded-full account-bar"
                                        data-width="<%= largeurBarre %>"></div>
                                </div>
                            </div>
                            <% } %>
                        </div>
                    <% } else { %>
                        <div class="p-8 text-center rounded-2xl bg-zinc-900/60 border border-dashed border-zinc-800">
                            <p class="text-sm text-zinc-400 mb-3">Aucun compte financier enregistré pour le moment.</p>
                            <a href="<%= request.getContextPath() %>/comptes"
                                class="inline-flex items-center gap-2 bg-orange-500 hover:bg-orange-600 text-white text-xs font-bold px-4 py-2.5 rounded-xl transition">
                                <i data-lucide="plus" class="w-4 h-4"></i> Créer mon premier compte
                            </a>
                        </div>
                    <% } %>
                </div>

            </div>
        </div>
    </main>

    <footer class="border-t border-zinc-900 py-5 mt-8 text-center text-xs text-zinc-500">
        Projet J2EE — Gestion du Budget Personnel • ENSA Agadir (2026 - 2027)
    </footer>

    <script>
        lucide.createIcons();
            document.querySelectorAll('.account-bar').forEach(el => {
                el.style.width = el.dataset.width;
            });
    </script>
</body>
</html>