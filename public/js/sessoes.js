// JavaScript para páginas de sessões - Versão Simplificada
console.log('Carregando sessoes.js');

// Aguardar DOM estar pronto
document.addEventListener('DOMContentLoaded', function() {
    console.log('DOM carregado');
    inicializarSessoes();
});

// Aguardar página completamente carregada
window.addEventListener('load', function() {
    console.log('Página completamente carregada');
    inicializarSessoes();
});

function inicializarSessoes() {
    console.log('Inicializando sessões...');
    
    // Inicializar contador
    atualizarContador();
    
    // Adicionar listeners aos checkboxes
    const checkboxes = document.querySelectorAll('input[name="vereadores_presentes[]"]');
    checkboxes.forEach(function(checkbox) {
        checkbox.addEventListener('change', atualizarContador);
    });
    
    // Contador de caracteres para título
    const tituloInput = document.getElementById('titulo');
    const tituloCount = document.getElementById('tituloCount');
    
    if (tituloInput && tituloCount) {
        function updateTituloCount() {
            const count = tituloInput.value.length;
            tituloCount.textContent = count;
            tituloCount.className = count > 255 ? 'text-danger' : '';
        }
        
        tituloInput.addEventListener('input', updateTituloCount);
        updateTituloCount();
    }

    // Controle de exibição dos campos de vídeo
    const videoDisponivelCheckbox = document.getElementById('video_disponivel');
    const videoFields = document.getElementById('video-fields');
    
    if (videoDisponivelCheckbox && videoFields) {
        videoDisponivelCheckbox.addEventListener('change', function() {
            if (this.checked) {
                videoFields.style.display = 'block';
            } else {
                videoFields.style.display = 'none';
                // Limpar campos quando desmarcar
                const campos = ['video_url', 'plataforma_video', 'thumbnail_url', 'duracao_video', 'data_gravacao', 'descricao_video'];
                campos.forEach(function(campo) {
                    const elemento = document.getElementById(campo);
                    if (elemento) elemento.value = '';
                });
            }
        });
    }
    
    console.log('Inicialização completa');
}



// Função para atualizar contador
function atualizarContador() {
    const checkboxes = document.querySelectorAll('input[name="vereadores_presentes[]"]:checked');
    const contador = document.getElementById('contador-presentes');
    
    if (contador) {
        contador.textContent = checkboxes.length;
        console.log('Contador atualizado:', checkboxes.length);
    }
}

// Função para adicionar item da pauta
function addPautaItem() {
    const container = document.getElementById('pauta-container');
    if (!container) return;
    
    const newItem = document.createElement('div');
    newItem.className = 'pauta-item mb-2';
    newItem.innerHTML = `
        <div class="input-group">
            <input type="text" class="form-control" name="pauta[]" 
                   placeholder="Item da pauta..." required>
            <button type="button" class="btn btn-outline-danger remove-pauta-item" 
                    onclick="removePautaItem(this)">
                <i class="fas fa-trash"></i>
            </button>
        </div>
    `;
    container.appendChild(newItem);
}

// Função para remover item da pauta
function removePautaItem(button) {
    const container = document.getElementById('pauta-container');
    if (!container) return;
    
    const items = container.querySelectorAll('.pauta-item');
    
    // Não permitir remover se for o último item
    if (items.length > 1) {
        button.closest('.pauta-item').remove();
    } else {
        alert('Deve haver pelo menos um item na pauta.');
    }
}

console.log('sessoes.js carregado completamente');