@props(['menu', 'isDropdown' => false, 'mobile' => false])

@if($menu->tipo === 'divider')
    @if($mobile)
        <li class="mobile-accordion-divider"></li>
    @elseif($isDropdown)
        <li><hr class="dropdown-divider"></li>
    @endif
@elseif($menu->tipo === 'dropdown' && $menu->children->count() > 0)
    @if($mobile)

        <!-- Accordion simples para mobile -->
        <li>
            <button class="botao-acordeao">
                @if($menu->icone)
                    <i class="{{ $menu->icone }} menu-icon"></i>
                @endif
                {{ $menu->titulo }}
            </button>
            <ul class="painel-acordeao">
                @foreach($menu->children()->where('ativo', true)->orderBy('ordem')->get() as $submenu)
                    @if($submenu->podeExibir())
                        <li>
                            <a href="{{ $submenu->getUrlCompleta() }}" 
                               @if($submenu->nova_aba) target="_blank" @endif>
                                @if($submenu->icone)
                                    <i class="{{ $submenu->icone }} menu-icon"></i>
                                @endif
                                {{ $submenu->titulo }}
                            </a>
                        </li>
                    @endif
                @endforeach
            </ul>
        </li>
    @else
        <!-- Dropdown para desktop -->
        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" id="dropdown{{ $menu->id }}" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                @if($menu->icone)
                    <i class="{{ $menu->icone }} me-1"></i>
                @endif
                {{ $menu->titulo }}
            </a>
            <ul class="dropdown-menu" aria-labelledby="dropdown{{ $menu->id }}">
                @foreach($menu->children()->where('ativo', true)->orderBy('ordem')->get() as $submenu)
                    @if($submenu->podeExibir())
                        <x-menu-item :menu="$submenu" :isDropdown="true" />
                    @endif
                @endforeach
            </ul>
        </li>
    @endif
@else
    @if($mobile)

        <!-- Item simples para mobile -->
        <li>
            <a href="{{ $menu->getUrlCompleta() }}" class="item-simples"
               @if($menu->nova_aba) target="_blank" @endif>
                @if($menu->icone)
                    <i class="{{ $menu->icone }} menu-icon"></i>
                @endif
                {{ $menu->titulo }}
            </a>
        </li>
    @elseif($isDropdown)
        <li>
            <a class="dropdown-item" href="{{ $menu->getUrlCompleta() }}" 
               @if($menu->nova_aba) target="_blank" @endif>
                @if($menu->icone)
                    <i class="{{ $menu->icone }} me-2"></i>
                @endif
                {{ $menu->titulo }}
            </a>
        </li>
    @else
        <li class="nav-item">
            @php
                $configuracoes = $menu->configuracoes;
                if (is_string($configuracoes)) {
                    $configuracoes = json_decode($configuracoes, true);
                }
                $classeCSS = isset($configuracoes['classe_css']) ? $configuracoes['classe_css'] : '';
            @endphp
            <a class="nav-link {{ $classeCSS }}" href="{{ $menu->getUrlCompleta() }}" 
               @if($menu->nova_aba) target="_blank" @endif>
                @if($menu->icone)
                    <i class="{{ $menu->icone }} me-1"></i>
                @endif
                {{ $menu->titulo }}
            </a>
        </li>
    @endif
@endif