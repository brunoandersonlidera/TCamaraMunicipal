/**
 * App Layout JavaScript
 * Funcionalidades gerais do layout público
 */

// Função para inicializar todos os scripts
function initializeAllScripts() {
    initializeSmoothScrolling();
    initializeScrollAnimations();
    initializeNavbarScroll();
    initializeAutoHideToolbar();
    initializeDropdowns();
    initializeMobileAccordionSidebar();
    initializeMobileSidebar();
    
    // Reinicializar dropdowns no redimensionamento da janela
    let resizeTimeout;
    window.addEventListener('resize', function() {
        clearTimeout(resizeTimeout);
        resizeTimeout = setTimeout(() => {
            initializeDropdowns();
            initializeMobileAccordionSidebar();
            initializeMobileSidebar();
        }, 250);
    });
}

// Função para forçar reinicialização
    function forceReinitializeAccordion() {
        initializeMobileAccordionSidebar();
    }

// Executar quando o DOM estiver pronto
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', function() {
        initializeAllScripts();
        // Reinicializa após um delay para garantir
        setTimeout(forceReinitializeAccordion, 500);
    });
} else {
    // DOM já está carregado
    initializeAllScripts();
    // Reinicializa após um delay para garantir
    setTimeout(forceReinitializeAccordion, 500);
}

// Disponibiliza globalmente para debug
window.forceReinitializeAccordion = forceReinitializeAccordion;

/**
 * Initialize Mobile Sidebar
 */
function initializeMobileSidebar() {
    // Tentar encontrar o botão por ID primeiro, depois por classe
    let mobileToggle = document.getElementById('mobile-menu-btn');
    if (!mobileToggle) {
        mobileToggle = document.querySelector('.mobile-menu-toggle');
    }
    
    const mobileSidebar = document.querySelector('.mobile-sidebar');
    const mobileOverlay = document.querySelector('.mobile-sidebar-overlay');
    const mobileClose = document.querySelector('.mobile-sidebar-close');
    
    if (!mobileToggle || !mobileSidebar || !mobileOverlay) {
        return;
    }
    
    // Função para abrir sidebar
    function openSidebar() {
        mobileSidebar.classList.add('active');
        mobileOverlay.classList.add('active');
        mobileToggle.classList.add('active');
        document.body.style.overflow = 'hidden';
    }
    
    // Função para fechar sidebar
    function closeSidebar() {
        mobileSidebar.classList.remove('active');
        mobileOverlay.classList.remove('active');
        mobileToggle.classList.remove('active');
        document.body.style.overflow = '';
    }
    
    // Função para toggle do sidebar
    function toggleSidebar(e) {
        e.preventDefault();
        e.stopPropagation();
        
        if (mobileSidebar.classList.contains('active')) {
            closeSidebar();
        } else {
            openSidebar();
        }
    }
    
    // Event listeners - múltiplos eventos para garantir compatibilidade
    mobileToggle.addEventListener('click', toggleSidebar);
    mobileToggle.addEventListener('touchstart', toggleSidebar);
    mobileToggle.addEventListener('touchend', function(e) {
        e.preventDefault();
    });
    
    // Fechar ao clicar no overlay
    mobileOverlay.addEventListener('click', closeSidebar);
    
    // Fechar ao clicar no botão de fechar
    if (mobileClose) {
        mobileClose.addEventListener('click', closeSidebar);
    }
    
    // Fechar ao pressionar ESC
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape' && mobileSidebar.classList.contains('active')) {
            closeSidebar();
        }
    });
    
    // Inicializar acordeão mobile personalizado
    initializeMobileAccordionSidebar();
}

/**
 * Initialize Mobile Accordion for Sidebar
 */
function initializeMobileAccordionSidebar() {
    const accordionButtons = document.querySelectorAll('[data-mobile-toggle="collapse"]');
    
    if (accordionButtons.length === 0) {
        // Accordion mobile simples
        
        // Aguarda um pouco para garantir que o DOM está pronto
        setTimeout(function() {
            // Seleciona todos os botões de acordeão dentro da sidebar mobile
            var botoesAcordeao = document.querySelectorAll('.mobile-sidebar .botao-acordeao');
            
            if (botoesAcordeao.length === 0) {
                return;
            }

            // Remove todos os event listeners existentes e adiciona novos
            botoesAcordeao.forEach(function(botao, index) {
                // Remove event listeners existentes clonando o elemento
                var novoBotao = botao.cloneNode(true);
                botao.parentNode.replaceChild(novoBotao, botao);
                
                // Adiciona o novo event listener
                 novoBotao.addEventListener('click', function(e) {
                     e.preventDefault();
                     e.stopPropagation();
                     
                     // Encontra o painel correspondente
                     var painel = this.nextElementSibling;
                     
                     if (!painel || !painel.classList.contains('painel-acordeao')) {
                         return;
                     }
                     
                     // Verifica se está aberto
                     var isAberto = this.classList.contains('ativo');
                     
                     if (isAberto) {
                         // Fechar
                         this.classList.remove('ativo');
                         painel.style.setProperty('max-height', '0px', 'important');
                         painel.style.setProperty('overflow', 'hidden', 'important');
                         painel.style.setProperty('opacity', '0', 'important');
                         
                     } else {
                         // Fechar todos os outros primeiro
                         document.querySelectorAll('.mobile-sidebar .botao-acordeao.ativo').forEach(function(outroBot) {
                             if (outroBot !== novoBotao) {
                                 outroBot.classList.remove('ativo');
                                 var outroPainel = outroBot.nextElementSibling;
                                 if (outroPainel) {
                                     outroPainel.style.setProperty('max-height', '0px', 'important');
                                     outroPainel.style.setProperty('overflow', 'hidden', 'important');
                                     outroPainel.style.setProperty('opacity', '0', 'important');
                                 }
                             }
                         });
                         
                         // Abrir este
                         this.classList.add('ativo');
                         
                         // Calcula a altura necessária e força a abertura
                         var alturaTotal = painel.scrollHeight;
                         painel.style.setProperty('max-height', alturaTotal + 'px', 'important');
                         painel.style.setProperty('overflow', 'visible', 'important');
                         painel.style.setProperty('opacity', '1', 'important');
                         
                         // Após a transição, define como auto
                         setTimeout(function() {
                             if (painel.style.maxHeight !== '0px') {
                                 painel.style.setProperty('max-height', 'auto', 'important');
                             }
                         }, 350);
                     }
                 });
            });
         }, 100);
        
        return;
    }
    
    accordionButtons.forEach((button, index) => {
        const targetId = button.getAttribute('data-mobile-target');
        const target = document.querySelector(targetId);
        
        console.log(`📌 Botão ${index + 1}:`, {
            button: button,
            targetId: targetId,
            target: target,
            hasTarget: !!target
        });
        console.log(`📋 Botão ${index + 1} classes:`, button.className);
        console.log(`📋 Botão ${index + 1} innerHTML:`, button.innerHTML);
        
        if (target) {
            console.log(`📦 Target classes:`, target.className);
            console.log(`📦 Target computed styles:`, window.getComputedStyle(target));
            console.log(`📦 Target max-height:`, window.getComputedStyle(target).maxHeight);
            console.log(`📦 Target opacity:`, window.getComputedStyle(target).opacity);
        }
        
        button.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            
            console.log('🖱️ Clique no botão:', this);
            console.log('🎯 Target ID:', targetId);
            console.log('🎯 Target Element:', target);
            
            if (!target) {
                console.error('❌ Target não encontrado para:', targetId);
                return;
            }
            
            const isExpanded = this.getAttribute('aria-expanded') === 'true';
            console.log('📊 Estado atual - Expandido:', isExpanded);
            
            // Fechar outros acordeões
            accordionButtons.forEach(otherButton => {
                if (otherButton !== this) {
                    const otherTargetId = otherButton.getAttribute('data-mobile-target');
                    const otherTarget = document.querySelector(otherTargetId);
                    
                    if (otherTarget && otherTarget.classList.contains('show')) {
                        console.log('🔒 Fechando outro acordeão:', otherTargetId);
                        console.log('🔒 Classes antes de remover .show:', otherTarget.className);
                        otherTarget.classList.remove('show');
                        console.log('🔒 Classes depois de remover .show:', otherTarget.className);
                        otherButton.setAttribute('aria-expanded', 'false');
                        const otherIcon = otherButton.querySelector('.accordion-icon');
                        if (otherIcon) {
                            otherIcon.style.transform = 'rotate(0deg)';
                        }
                    }
                }
            });
            
            if (isExpanded) {
                // Fechar acordeão atual
                console.log('🔒 Fechando acordeão atual');
                console.log('📤 Classes antes de remover .show:', target.className);
                target.classList.remove('show');
                console.log('📤 Classes depois de remover .show:', target.className);
                this.setAttribute('aria-expanded', 'false');
            } else {
                // Abrir acordeão atual
                console.log('🔓 Abrindo acordeão atual');
                console.log('📥 Classes antes de adicionar .show:', target.className);
                target.classList.add('show');
                console.log('📥 Classes depois de adicionar .show:', target.className);
                console.log('📥 Computed styles após .show:', window.getComputedStyle(target));
                console.log('📥 Max-height após .show:', window.getComputedStyle(target).maxHeight);
                console.log('📥 Opacity após .show:', window.getComputedStyle(target).opacity);
                this.setAttribute('aria-expanded', 'true');
            }
            
            // Rotacionar ícone
            const icon = this.querySelector('.accordion-icon');
            if (icon) {
                const newRotation = isExpanded ? '0deg' : '180deg';
                console.log(`🔄 Rotacionando ícone para: ${newRotation}`);
                icon.style.transform = `rotate(${newRotation})`;
            }
            
            console.log('✅ Accordion toggle concluído');
        });
        
        // Adicionar suporte para teclado
        button.addEventListener('keydown', function(e) {
            if (e.key === 'Enter' || e.key === ' ') {
                e.preventDefault();
                this.click();
            }
        });
    });
    
    console.log('🏁 initializeMobileAccordionSidebar concluída');
    console.log('✅ Mobile Accordion Sidebar inicializado com sucesso!');
}

/**
 * Smooth scrolling for anchor links
 */
function initializeSmoothScrolling() {
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            const href = this.getAttribute('href');
            
            // Verifica se é realmente uma âncora interna (começa com #)
            if (!href || !href.startsWith('#') || href.length <= 1) {
                return; // Deixa o comportamento padrão do link
            }
            
            e.preventDefault();
            
            try {
                const target = document.querySelector(href);
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            } catch (error) {
                console.warn('Erro ao tentar fazer scroll suave para:', href, error);
                // Em caso de erro, deixa o comportamento padrão
            }
        });
    });
}

/**
 * Ocultar/mostrar a barra fixa ao rolar (desktop)
 */
function initializeAutoHideToolbar() {
    const toolbar = document.querySelector('.fixed-toolbar-section');
    if (!toolbar) return;

    // Desabilitar auto-hide em telas móveis para evitar saltos de layout
    const isMobile = () => window.innerWidth <= 991.98;
    if (isMobile()) return;

    let lastScrollY = window.scrollY;
    let ticking = false;
    const threshold = 10;      // sensibilidade de detecção (px)
    const minShowY = 50;       // manter visível próximo ao topo

    function onScroll() {
        if (!ticking) {
            window.requestAnimationFrame(update);
            ticking = true;
        }
    }

    function update() {
        const currentY = window.scrollY;
        const diff = currentY - lastScrollY;

        // Mostrar sempre quando próximos ao topo
        if (currentY <= minShowY) {
            toolbar.classList.remove('fixed-toolbar-hidden');
        } else if (diff > threshold) {
            // Rolando para baixo
            toolbar.classList.add('fixed-toolbar-hidden');
        } else if (diff < -threshold) {
            // Rolando para cima
            toolbar.classList.remove('fixed-toolbar-hidden');
        }

        lastScrollY = currentY;
        ticking = false;
    }

    window.addEventListener('scroll', onScroll, { passive: true });

    // Ajustar comportamento ao redimensionar
    window.addEventListener('resize', () => {
        if (isMobile()) {
            toolbar.classList.remove('fixed-toolbar-hidden');
        }
    });
}

/**
 * Add animation classes on scroll
 */
function initializeScrollAnimations() {
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting && entry.target && entry.target.classList) {
                try {
                    entry.target.classList.add('animate-fade-in-up');
                } catch (error) {
                    console.warn('Erro ao adicionar classe de animação:', error);
                }
            }
        });
    }, observerOptions);

    // Observe all cards and sections
    document.querySelectorAll('.card-custom, .section-title').forEach(el => {
        observer.observe(el);
    });
}

/**
 * Navbar background on scroll
 */
function initializeNavbarScroll() {
    window.addEventListener('scroll', function() {
        const navbar = document.querySelector('.navbar-custom');
        const navbarFallback = document.querySelector('.navbar');
        
        if (navbar) {
            if (window.scrollY > 50) {
                navbar.style.background = 'linear-gradient(135deg, rgba(30, 58, 138, 0.95) 0%, rgba(30, 64, 175, 0.95) 100%)';
                navbar.style.backdropFilter = 'blur(10px)';
            } else {
                navbar.style.background = 'linear-gradient(135deg, var(--primary-color) 0%, var(--primary-dark) 100%)';
                navbar.style.backdropFilter = 'none';
            }
        }
        
        if (navbarFallback) {
            if (window.scrollY > 50) {
                navbarFallback.style.backgroundColor = 'rgba(13, 110, 253, 0.95)';
            } else {
                navbarFallback.style.backgroundColor = 'rgba(13, 110, 253, 0.9)';
            }
        }
    });
}

/**
 * Initialize Bootstrap dropdowns with hover functionality
 */
function initializeDropdowns() {
    const dropdowns = document.querySelectorAll('.navbar-nav .dropdown');
    
    dropdowns.forEach(dropdown => {
        const dropdownToggle = dropdown.querySelector('.dropdown-toggle');
        const dropdownMenu = dropdown.querySelector('.dropdown-menu');
        let hoverTimeout;
        
        // Desabilitar o comportamento padrão de clique do Bootstrap
        if (dropdownToggle) {
            dropdownToggle.removeAttribute('data-bs-toggle');
            dropdownToggle.addEventListener('click', function(e) {
                e.preventDefault();
                return false;
            });
        }
        
        // Implementar hover para mostrar dropdown
        dropdown.addEventListener('mouseenter', function() {
            clearTimeout(hoverTimeout);
            
            // Fechar outros dropdowns abertos
            dropdowns.forEach(otherDropdown => {
                if (otherDropdown !== dropdown && otherDropdown && otherDropdown.classList) {
                    try {
                        otherDropdown.classList.remove('show');
                        const otherMenu = otherDropdown.querySelector('.dropdown-menu');
                        if (otherMenu && otherMenu.classList) {
                            otherMenu.classList.remove('show');
                        }
                    } catch (error) {
                        console.warn('Erro ao fechar dropdown:', error);
                    }
                }
            });
            
            // Mostrar dropdown atual
            if (dropdown && dropdown.classList) {
                try {
                    dropdown.classList.add('show');
                    if (dropdownMenu && dropdownMenu.classList) {
                        dropdownMenu.classList.add('show');
                    }
                } catch (error) {
                    console.warn('Erro ao mostrar dropdown:', error);
                }
            }
        });
        
        // Implementar hover para esconder dropdown com delay
        dropdown.addEventListener('mouseleave', function() {
            hoverTimeout = setTimeout(() => {
                if (dropdown && dropdown.classList) {
                    try {
                        dropdown.classList.remove('show');
                        if (dropdownMenu && dropdownMenu.classList) {
                            dropdownMenu.classList.remove('show');
                        }
                    } catch (error) {
                        console.warn('Erro ao esconder dropdown:', error);
                    }
                }
            }, 150); // Pequeno delay para melhor UX
        });
        
        // Manter dropdown aberto quando hover sobre o menu
        if (dropdownMenu) {
            dropdownMenu.addEventListener('mouseenter', function() {
                clearTimeout(hoverTimeout);
            });
            
            dropdownMenu.addEventListener('mouseleave', function() {
                hoverTimeout = setTimeout(() => {
                    if (dropdown && dropdown.classList) {
                        try {
                            dropdown.classList.remove('show');
                            if (dropdownMenu && dropdownMenu.classList) {
                                dropdownMenu.classList.remove('show');
                            }
                        } catch (error) {
                            console.warn('Erro ao esconder dropdown menu:', error);
                        }
                    }
                }, 150);
            });
        }
    });
    
    // Para dispositivos móveis, manter comportamento de clique
    if (window.innerWidth <= 991.98) {
        dropdowns.forEach(dropdown => {
            const dropdownToggle = dropdown.querySelector('.dropdown-toggle');
            if (dropdownToggle) {
                dropdownToggle.setAttribute('data-bs-toggle', 'dropdown');
                dropdownToggle.removeEventListener('click', function(e) {
                    e.preventDefault();
                });
            }
        });
    }
}

/**
 * Inicializar funcionalidade do acordeão mobile
 */
function initializeMobileAccordion() {
    const accordionButtons = document.querySelectorAll('.mobile-accordion-button');
    
    // Se não há botões, não há nada para inicializar
    if (accordionButtons.length === 0) {
        return;
    }
    
    accordionButtons.forEach((button, index) => {
        // Remover listeners existentes para evitar duplicação
        button.removeEventListener('click', handleAccordionClick);
        
        // Adicionar listener para clique
        button.addEventListener('click', handleAccordionClick);
        
        // Melhorar acessibilidade com teclado
        button.addEventListener('keydown', function(e) {
            if (e.key === 'Enter' || e.key === ' ') {
                e.preventDefault();
                handleAccordionClick.call(this, e);
            }
        });
        
        // Adicionar animação de entrada escalonada
        button.style.animationDelay = `${index * 0.1}s`;
    });
    
    // Fechar outros acordeões quando um for aberto (comportamento de acordeão)
    function handleAccordionClick(e) {
        e.preventDefault();
        e.stopPropagation();
        
        const button = this;
        const targetId = button.getAttribute('data-mobile-target');
        const targetCollapse = document.querySelector(targetId);
        const isExpanded = button.getAttribute('aria-expanded') === 'true';
        
        // Fechar todos os outros acordeões com animação suave
        const allButtons = document.querySelectorAll('.mobile-accordion-button');
        const allCollapses = document.querySelectorAll('.mobile-accordion-collapse');
        
        allButtons.forEach(btn => {
            if (btn !== button && btn && btn.classList) {
                try {
                    btn.setAttribute('aria-expanded', 'false');
                    btn.classList.remove('active');
                    
                    // Animação do ícone
                    const icon = btn.querySelector('.accordion-icon');
                    if (icon) {
                        icon.style.animation = 'iconRotateBack 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94) forwards';
                    }
                } catch (error) {
                    console.warn('Erro ao fechar botão do acordeão:', error);
                }
            }
        });
        
        allCollapses.forEach(collapse => {
            if (collapse !== targetCollapse && collapse && collapse.classList) {
                try {
                    // Animação de fechamento suave
                    collapse.style.animation = 'slideUpFade 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94) forwards';
                    setTimeout(() => {
                        collapse.classList.remove('show');
                        collapse.style.animation = '';
                    }, 600);
                } catch (error) {
                    console.warn('Erro ao fechar collapse do acordeão:', error);
                }
            }
        });
        
        // Toggle do acordeão atual com animações
        if (isExpanded) {
            // Fechar com animação
            if (button && button.classList && targetCollapse && targetCollapse.classList) {
                try {
                    button.setAttribute('aria-expanded', 'false');
                    button.classList.remove('active');
                    
                    // Animação do ícone
                    const icon = button.querySelector('.accordion-icon');
                    if (icon) {
                        icon.style.animation = 'iconRotateBack 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94) forwards';
                    }
                    
                    // Animação de fechamento
                    targetCollapse.style.animation = 'slideUpFade 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94) forwards';
                    setTimeout(() => {
                        targetCollapse.classList.remove('show');
                        targetCollapse.style.animation = '';
                    }, 600);
                } catch (error) {
                    console.warn('Erro ao fechar acordeão:', error);
                }
            }
        } else {
            // Abrir com animação
            if (button && button.classList && targetCollapse && targetCollapse.classList) {
                try {
                    button.setAttribute('aria-expanded', 'true');
                    button.classList.add('active');
                    
                    // Animação do ícone
                    const icon = button.querySelector('.accordion-icon');
                    if (icon) {
                        icon.style.animation = 'iconRotate 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94) forwards';
                    }
                    
                    // Animação de abertura
                    targetCollapse.classList.add('show');
                    targetCollapse.style.animation = 'slideDownFade 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94) forwards';
                    
                    // Animação escalonada dos itens filhos
                    const childLinks = targetCollapse.querySelectorAll('.mobile-nav-link');
                    childLinks.forEach((link, index) => {
                        link.style.opacity = '0';
                        link.style.transform = 'translateX(-20px)';
                        setTimeout(() => {
                            link.style.transition = 'all 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94)';
                            link.style.opacity = '1';
                            link.style.transform = 'translateX(0)';
                        }, 200 + (index * 100));
                    });
                } catch (error) {
                    console.warn('Erro ao abrir acordeão:', error);
                }
            }
        }
    }
    
    // Fechar acordeão quando clicar fora
    document.addEventListener('click', function(e) {
        const isAccordionClick = e.target.closest('.mobile-accordion-item');
        
        if (!isAccordionClick) {
            // Fechar todos os acordeões
            const allButtons = document.querySelectorAll('.mobile-accordion-button');
            const allCollapses = document.querySelectorAll('.mobile-accordion-collapse');
            
            allButtons.forEach(btn => {
                if (btn && btn.classList) {
                    try {
                        btn.setAttribute('aria-expanded', 'false');
                        btn.classList.remove('active');
                    } catch (error) {
                        console.warn('Erro ao fechar botão do acordeão:', error);
                    }
                }
            });
            
            allCollapses.forEach(collapse => {
                if (collapse && collapse.classList) {
                    try {
                        collapse.classList.remove('show');
                    } catch (error) {
                        console.warn('Erro ao fechar collapse do acordeão:', error);
                    }
                }
            });
        }
    });
    
    // Fechar acordeão quando o menu principal for fechado
    const navbarToggler = document.querySelector('.navbar-toggler');
    const navbarCollapse = document.querySelector('.navbar-collapse');
    
    if (navbarToggler && navbarCollapse) {
        navbarToggler.addEventListener('click', function() {
            // Se o menu está sendo fechado, fechar todos os acordeões
            if (navbarCollapse.classList.contains('show')) {
                setTimeout(() => {
                    const allButtons = document.querySelectorAll('.mobile-accordion-button');
                    const allCollapses = document.querySelectorAll('.mobile-accordion-collapse');
                    
                    allButtons.forEach(btn => {
                        if (btn && btn.classList) {
                            try {
                                btn.setAttribute('aria-expanded', 'false');
                                btn.classList.remove('active');
                            } catch (error) {
                                console.warn('Erro ao fechar botão do acordeão:', error);
                            }
                        }
                    });
                    
                    allCollapses.forEach(collapse => {
                        if (collapse && collapse.classList) {
                            try {
                                collapse.classList.remove('show');
                            } catch (error) {
                                console.warn('Erro ao fechar collapse do acordeão:', error);
                            }
                        }
                    });
                }, 100);
            }
        });
    }
}

// Função de teste manual para debug
window.testMobileAccordion = function() {
    console.log('=== TESTE MANUAL DO ACCORDION MOBILE ===');
    
    // Encontrar todos os botões de toggle
    const toggleButtons = document.querySelectorAll('[data-mobile-toggle="collapse"]');
    console.log('Botões encontrados:', toggleButtons.length);
    
    toggleButtons.forEach((button, index) => {
        console.log(`Botão ${index + 1}:`, {
            element: button,
            target: button.getAttribute('data-mobile-target'),
            innerHTML: button.innerHTML.substring(0, 50) + '...'
        });
        
        const targetId = button.getAttribute('data-mobile-target');
        if (targetId) {
            const targetElement = document.querySelector(targetId);
            console.log(`Target ${index + 1}:`, {
                element: targetElement,
                id: targetId,
                exists: !!targetElement,
                classes: targetElement ? targetElement.className : 'N/A',
                computedStyle: targetElement ? {
                    maxHeight: getComputedStyle(targetElement).maxHeight,
                    opacity: getComputedStyle(targetElement).opacity,
                    display: getComputedStyle(targetElement).display
                } : 'N/A'
            });
        }
    });
    
    // Testar toggle manual no primeiro botão
    if (toggleButtons.length > 0) {
        console.log('Testando toggle manual no primeiro botão...');
        const firstButton = toggleButtons[0];
        const targetId = firstButton.getAttribute('data-mobile-target');
        const targetElement = document.querySelector(targetId);
        
        if (targetElement) {
            console.log('Estado antes do toggle:', {
                hasShow: targetElement.classList.contains('show'),
                maxHeight: getComputedStyle(targetElement).maxHeight,
                opacity: getComputedStyle(targetElement).opacity
            });
            
            // Simular clique
            firstButton.click();
            
            setTimeout(() => {
                console.log('Estado após o toggle:', {
                    hasShow: targetElement.classList.contains('show'),
                    maxHeight: getComputedStyle(targetElement).maxHeight,
                    opacity: getComputedStyle(targetElement).opacity
                });
            }, 100);
        }
    }
};

// Função para testar o accordion simples
window.testAccordion = function() {
    console.log('=== Teste do Accordion Simples ===');
    
    const botoes = document.querySelectorAll('.botao-acordeao');
    console.log('Botões encontrados:', botoes.length);
    
    botoes.forEach((botao, index) => {
        console.log(`Botão ${index}:`, botao);
        const painel = botao.nextElementSibling;
        console.log(`  - Painel:`, painel);
        console.log(`  - Painel scrollHeight:`, painel ? painel.scrollHeight : 'N/A');
        console.log(`  - Painel maxHeight atual:`, painel ? painel.style.maxHeight : 'N/A');
        console.log(`  - Painel computed maxHeight:`, painel ? getComputedStyle(painel).maxHeight : 'N/A');
    });
    
    if (botoes.length > 0) {
        console.log('Testando primeiro botão...');
        botoes[0].click();
    }
};




function debugMenuStructure() {
    console.log('=== DEBUG ESTRUTURA DOS MENUS ===');
    
    const mobileSidebar = document.querySelector('.mobile-sidebar');
    if (!mobileSidebar) {
        console.error('❌ Mobile sidebar não encontrado!');
        return;
    }
    
    console.log('✅ Mobile sidebar encontrado');
    
    const mobileNav = mobileSidebar.querySelector('.mobile-nav');
    if (!mobileNav) {
        console.error('❌ Mobile nav não encontrado!');
        return;
    }
    
    console.log('✅ Mobile nav encontrado');
    
    // Verificar todos os itens de menu
    const menuItems = mobileNav.querySelectorAll('li');
    console.log(`📋 Total de itens de menu: ${menuItems.length}`);
    
    menuItems.forEach((item, index) => {
        const button = item.querySelector('.botao-acordeao');
        const panel = item.querySelector('.painel-acordeao');
        const simpleLink = item.querySelector('.item-simples');
        
        if (button && panel) {
            console.log(`📁 Item ${index + 1}: ACCORDION`);
            console.log(`   - Botão: "${button.textContent.trim()}"`);
            console.log(`   - Painel encontrado: ${panel ? 'SIM' : 'NÃO'}`);
            
            if (panel) {
                const subItems = panel.querySelectorAll('li');
                console.log(`   - Subitens: ${subItems.length}`);
                subItems.forEach((subItem, subIndex) => {
                    const link = subItem.querySelector('a');
                    if (link) {
                        console.log(`     ${subIndex + 1}. ${link.textContent.trim()}`);
                    }
                });
            }
        } else if (simpleLink) {
            console.log(`🔗 Item ${index + 1}: LINK SIMPLES - "${simpleLink.textContent.trim()}"`);
        } else {
            console.log(`❓ Item ${index + 1}: TIPO DESCONHECIDO`);
            console.log('   HTML:', item.innerHTML);
        }
    });
    
    // Verificar especificamente os menus que deveriam ter submenus
    const expectedMenus = ['Sobre', 'Legislativo', 'Transparência'];
    expectedMenus.forEach(menuName => {
        const found = Array.from(menuItems).find(item => {
            const button = item.querySelector('.botao-acordeao');
            return button && button.textContent.trim().includes(menuName);
        });
        
        if (found) {
            console.log(`✅ Menu "${menuName}" encontrado como accordion`);
        } else {
            console.log(`❌ Menu "${menuName}" NÃO encontrado como accordion`);
        }
    });
    
    console.log('=== FIM DEBUG ESTRUTURA ===');
}