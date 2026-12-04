# 1. Comparação Ruby vs. Python

| **Ruby** | **Python** | **Utilidade** |
| --- | --- | --- |
| `**` | `**` | Exponenciação |
|  `to_s`  | `str()` | Conversão para texto |
| `lenght` | `len()` | Comprimento |
| `%` | `%` | Módulo |
| `match?` | `re.fullmatcht()` | Validação com expressões regulares |
| `delete()` | `replace()` | Remoção de caracteres (com diferenças) |
| `reverse` | `[::-1]` | Inverter texto |
| `gsub` | `re.sub()` | Substituição com expressões regulares |
| `strip` | `strip()` | Remover espaços exteriores |

**Uma diferença importante:** Ruby e Python têm abordagens diferentes para validar e formatar strings, embora o objetivo seja exatamente o mesmo.

# 2. Diferença entre os testes de primalidade

| **Python** | **Ruby** |
| --- | --- |
| SymPy `isprime()` | OpenSSL `prime?` |
| BPSW para inteiros grandes | Miller-Rabin |
| Inclui teste forte de Lucas | Teste probabilíticos de Miller-Rabin |
| Provável primo | Provável primo |

**Atenção:** o OpenSSL pode utilizar mais do que uma ronda de Miller-Rabin, dependendo da versão e da implementação. Não devemos assumir que executa apenas uma.

Se ambos devolverem `False`, o número é composto. Se devolverem `True`, temos resultados de provável proximidade que ainda não constituem uma prova matemática definitiva.
**Nota:** Também é importante não confundir `False` com uma mera suspeita: nos dois casos, um resultado negativo significa que o número é composto.

# 3. Teste de primalidade Baillie-PSW (BPSW)

> O Baillie–PSW (BPSW) é um algoritmo de teste de primalidade probabilístico, utilizado para determinar se um número inteiro é composto ou provavelmente primo. Combina o teste forte de Miller–Rabin com base 2 e o teste forte de Lucas.

O algoritmo é particularmente eficaz para números inteiros muito grandes. Apesar de não existir uma demonstração matemática de que nunca classifica incorretamente um número composto como provavelmente primo, não são conhecidos contraexemplos.

**Como funciona**

Para testar se um número ímpar \(n > 2\) é primo, o BPSW executa as seguintes etapas:

1. **Divisão por tentativa (Trial Division)**

   Verifica se \(n\) é divisível por pequenos números primos. Esta etapa permite eliminar rapidamente muitos números compostos antes de executar testes mais complexos.

2. **Teste forte de Miller–Rabin com base 2**

   Decompõe-se \(n-1\) na forma:

   \[
   n-1=2^s \times d
   \]

   onde \(d\) é ímpar.

   Aplica-se o teste de Miller–Rabin utilizando a base fixa \(a=2\). Se o número falhar, é definitivamente composto.

3. **Teste forte de Lucas**

   Utiliza uma sequência de Lucas e parâmetros selecionados através do método de Selfridge.

   Geralmente, escolhe-se um parâmetro \(D\) que satisfaça:

   \[
   \left(\frac{D}{n}\right)=-1
   \]

   sendo esta expressão o símbolo de Jacobi.

   O teste verifica se o número satisfaz determinadas congruências modulares associadas à sequência de Lucas.

Se o número passar em todas as etapas, é classificado como **provavelmente primo**.

**Por que o BPSW é tão eficaz?**

- **Ausência de contraexemplos conhecidos:** não foram encontrados números compostos que passem simultaneamente no teste forte de Miller–Rabin de base 2 e no teste forte de Lucas.
- **Elevada fiabilidade:** a combinação de dois testes matematicamente diferentes reduz significativamente a possibilidade de um número composto ser classificado como provavelmente primo.
- **Desempenho:** combina testes de aritmética modular que são eficientes mesmo para inteiros muito grandes.

É importante distinguir a ausência de contraexemplos conhecidos de uma prova matemática de que estes não existem.

**Vantagens e desvantagens para inteiros grandes**

| Aspeto | Detalhes |
|---|---|
| Fiabilidade | Muito elevada na prática, embora não exista uma prova geral de ausência de falsos positivos |
| Desempenho | Eficiente para números inteiros de grandes dimensões |
| Implementação | Mais complexa do que Miller–Rabin isoladamente |
| Aplicações | Bibliotecas matemáticas e testes de primalidade de inteiros grandes |
| Limitação | Não constitui uma demonstração matemática definitiva de primalidade |

# 4. Teste Probabilístico de Miller-Rabin

> O teste de Miller–Rabin é um algoritmo probabilístico utilizado para determinar se um número inteiro é composto ou provavelmente primo.

Se o número falhar no teste, é definitivamente composto. Se passar, é considerado provavelmente primo. A repetição do teste com diferentes bases independentes aumenta a confiança no resultado.

**Como funciona**

Para testar um número ímpar \(n > 2\):

1. **Decompor \(n-1\)**

   Escreve-se:

   \[
   n-1=2^s \times d
   \]

   onde \(d\) é ímpar e \(s \geq 1\).

2. **Escolher uma base \(a\)**

   Seleciona-se um inteiro aleatório tal que:

   \[
   2 \leq a \leq n-2
   \]

3. **Calcular a primeira potência modular**

   \[
   x=a^d \bmod n
   \]

   - Se \(x=1\) ou \(x=n-1\), a ronda passa.
   - Caso contrário, continua-se para a etapa seguinte.

4. **Elevar ao quadrado sucessivamente**

   Calcula-se:

   \[
   x=x^2 \bmod n
   \]

   Repetindo o processo até um máximo de \(s-1\) vezes:

   - Se \(x=n-1\), a ronda passa.
   - Se \(x=1\) sem ter aparecido anteriormente \(n-1\), o número é composto.
   - Se nenhuma das condições anteriores ocorrer, o número é composto.

Se o número passar em todas as rondas, é considerado provavelmente primo.

**Por que funciona?**

Se \(n\) for primo, as únicas raízes quadradas de 1 módulo \(n\) são 1 e -1.

Esta propriedade permite identificar determinados números compostos através das suas incongruências matemáticas.

Para qualquer número composto ímpar, a probabilidade de passar numa ronda com uma base escolhida aleatoriamente é, no máximo, \(1/4\).

Ao repetir o teste com \(k\) bases independentes, a probabilidade máxima de um número composto passar todas as rondas é:

\[
P \leq \left(\frac{1}{4}\right)^k
\]

**Vantagens e desvantagens**

| Aspeto | Detalhes |
|---|---|
| Desempenho | Muito eficiente para números grandes |
| Implementação | Relativamente simples |
| Fiabilidade | Aumenta com o número de rondas independentes |
| Resultado negativo | Demonstra que o número é composto |
| Resultado positivo | Indica que o número é provavelmente primo |
| Limitação | Não constitui, por si só, uma prova definitiva de primalidade |
