<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\LegalDocument;
use Carbon\Carbon;

class TermsOfUseSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Verificar se já existe um documento de termos de uso
        $existingTerms = LegalDocument::where('type', 'terms')->first();
        
        if (!$existingTerms) {
            LegalDocument::create([
                'type' => 'terms',
                'title' => 'Termos de Uso do Portal da Câmara Municipal',
                'content' => '<h2>1. Aceitação dos Termos</h2>
<p>Bem-vindo ao portal eletrônico da Câmara Municipal. Ao acessar e utilizar este portal, você concorda em cumprir e estar vinculado aos seguintes termos e condições de uso.</p>

<h2>2. Definições</h2>
<p>Para os fins destes Termos de Uso, consideram-se as seguintes definições:</p>
<ul>
    <li><strong>Portal:</strong> O site oficial da Câmara Municipal e todos os seus serviços online.</li>
    <li><strong>Usuário:</strong> Qualquer pessoa que acesse ou utilize o portal.</li>
    <li><strong>Serviços:</strong> Todas as funcionalidades disponibilizadas através do portal.</li>
</ul>

<h2>3. Uso Permitido</h2>
<p>Você pode utilizar o portal para:</p>
<ul>
    <li>Consultar informações públicas sobre as atividades da Câmara Municipal</li>
    <li>Fazer solicitações via e-SIC (Sistema Eletrônico do Serviço de Informação ao Cidadão)</li>
    <li>Participar de consultas públicas e audiências</li>
    <li>Acompanhar sessões e votações</li>
    <li>Acessar documentos e legislações municipais</li>
</ul>

<h2>4. Responsabilidades do Usuário</h2>
<p>É sua responsabilidade:</p>
<ul>
    <li>Utilizar o portal de forma ética e em conformidade com a legislação brasileira</li>
    <li>Não tentar acessar áreas restritas ou comprometer a segurança do sistema</li>
    <li>Fornecer informações verdadeiras quando solicitado</li>
    <li>Respeitar os direitos de propriedade intelectual</li>
</ul>

<h2>5. Proteção de Dados</h2>
<p>A coleta e tratamento de dados pessoais seguem nossa Política de Privacidade e a Lei Geral de Proteção de Dados (LGPD).</p>

<h2>6. Limitação de Responsabilidade</h2>
<p>A Câmara Municipal não se responsabiliza por:</p>
<ul>
    <li>Interrupções temporárias do serviço</li>
    <li>Uso indevido das informações pelos usuários</li>
    <li>Danos decorrentes de falhas técnicas</li>
</ul>

<h2>7. Modificações</h2>
<p>Estes termos podem ser modificados a qualquer momento. As alterações entrarão em vigor imediatamente após sua publicação no portal.</p>

<h2>8. Lei Aplicável e Foro</h2>
<p>Estes Termos de Uso são regidos pela legislação brasileira. Fica eleito o foro da comarca onde está situada a Câmara Municipal para dirimir quaisquer controvérsias.</p>

<h2>9. Contato</h2>
<p>Para dúvidas sobre estes termos, entre em contato através dos canais oficiais da Câmara Municipal.</p>',
                'summary' => 'Termos e condições para uso do portal eletrônico da Câmara Municipal, estabelecendo direitos e deveres dos usuários.',
                'version' => '1.0',
                'effective_date' => Carbon::now(),
                'created_by' => 1,
                'is_active' => true,
            ]);
            
            $this->command->info('Documento de Termos de Uso criado com sucesso!');
        } else {
            $this->command->info('Documento de Termos de Uso já existe.');
        }
    }
}