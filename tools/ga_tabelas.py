#!/usr/bin/env python3
"""Exporta as tabelas de posicionamento, IA, camera, paletas e transicoes de tela do Golden Axe em CSV/JSON.
uso: python3 tools/ga_tabelas.py SAIDA   (rodar depois de ga_codigo.py, que produz simbolos.csv)"""
import csv, json, os, sys
from ga_dados import Rom
import ga_modulos as M
R = Rom(); w, sw, l, b = R.w, R.sw, R.l, R.b
S = sys.argv[1]; IA = f'{S}/05_ia_e_posicionamento/tabelas'; TR = f'{S}/06_motor/transicoes/tabelas'; PA = f'{S}/06_motor/paletas'
for d in (IA, TR, PA): os.makedirs(d, exist_ok=True)
SIM = {int(x['endereco'].strip('$'), 16): x['nome'] for x in csv.DictReader(open(f'{S}/06_motor/simbolos.csv'))}
nome = lambda a: SIM.get(a, f'${a:05X}')
quem = lambda a: (M.de(a) or ('',) * 5)[3]
def c(cam, cab, lin):
    with open(cam, 'w', newline='') as f: q = csv.writer(f); q.writerow(cab); q.writerows(lin)
    print(cam[len(S) + 1:], len(lin))
def j(cam, o): json.dump(o, open(cam, 'w'), ensure_ascii=False, indent=1); print(cam[len(S) + 1:])
def h(v, n=4): return f'${v:0{n}X}'

# ---- aparicao dos inimigos: lida por $C274 quando a camera passa da coluna indicada
def lista(a):
    o = []
    while w(a) < 0x2000: o.append((a, w(a), w(a + 2), w(a + 4), w(a + 6), l(a + 8))); a += 12
    return o
CAB = ['lista', 'fase', 'ordem', 'endereco', 'camera_x', 'x', 'z', 'espera_ate_restarem', 'inicializador', 'objeto']
lin = []
for tp, base in (('normal', 0x38EE2), ('bonus', 0x38EF6)):
    for f in range(5): lin += [(tp, f + 1, i + 1, h(r[0], 5), h(r[1]), h(r[2]), h(r[3]), r[4], h(r[5], 5), quem(r[5])) for i, r in enumerate(lista(l(base + 4 * f)))]
lin += [('demonstracao', '', i + 1, h(r[0], 5), h(r[1]), h(r[2]), h(r[3]), r[4], h(r[5], 5), quem(r[5])) for i, r in enumerate(lista(0x38F0C))]
lin += [('abertura', '', i + 1, h(r[0], 5), h(r[1]), h(r[2]), h(r[3]), r[4], h(r[5], 5), quem(r[5])) for i, r in enumerate(lista(0x37A94))]
c(f'{IA}/aparicao_dos_inimigos.csv', CAB, lin)
# valores que cada inicializador grava no objeto
import ga_rastreio as T
lin = []
CAMPO = {0: 'marcas', 2: 'manipulador', 6: 'quadro', 8: 'numero_do_slot', 9: 'tipo_de_caixa', 0xB: 'paleta', 0xC: 'espelhamento', 0xD: 'prioridade', 0x10: 'x', 0x14: 'z', 0x18: 'altura', 0x22: 'estado', 0x23: 'passo', 0x24: 'contador', 0x28: 'script', 0x74: 'parametro_de_aparicao'}
for a in sorted({l(p + 8) for t in [l(0x38EE2 + 4 * f) for f in range(5)] + [l(0x38EF6 + 4 * f) for f in range(5)] + [0x38F0C] for p in [r[0] for r in lista(t)]}):
    p, fila, visto, n = a, [], set(), 0
    while p in T.code and n < 60 and p not in visto:
        visto.add(p); n += 1; o = w(p); q = p + T.code[p]
        if o in (0x1D7C, 0x3D7C): lin.append((quem(a), h(a, 5), h(p, 5), f'+${w(p + 4):02X}', CAMPO.get(w(p + 4), ''), 'byte' if o == 0x1D7C else 'word', h(w(p + 2) & (0xFF if o == 0x1D7C else 0xFFFF), 2)))
        if o == 0x4E75 or o & 0xFFC0 in (0x4EC0, 0x4ED0): break
        if o == 0x4EF9: q = l(p + 2)
        elif o & 0xFF00 == 0x6000: d = o & 255; q = p + 2 + (sw(p + 2) if d == 0 else d - (d >> 7 << 8))
        p = q
c(f'{IA}/valores_iniciais_por_inimigo.csv', ['objeto', 'inicializador', 'instrucao', 'campo', 'significado', 'tamanho', 'valor'], lin)
# ---- camera
lin = []
for f in range(5):
    p = 0x38EA4 + w(0x38EA4 + 2 * f)
    lin += [(f + 1, i + 1, h(w(p + 2 * i))) for i in range(8) if w(p + 2 * i) <= 0x14C0 and all(w(p + 2 * m) < 0x14C0 for m in range(i))]
c(f'{IA}/paradas_de_camera.csv', ['fase', 'parada', 'camera_x'], lin)
# ---- limites do chao e altura: X, valor, deslocamento e inclinacao (z = valor + (x-X)*dz/dx)
lin = []
for t, n in ((0xCCFA, 'limite_a ($CCFA)'), (0xCD4A, 'limite_b ($CD4A)'), (0xCDB2, 'linha_de_aparicao_de_reforcos_e_magias ($CDB2)')):
    a = t
    while w(a) != 0xFFFF: lin.append((n, h(a, 5), h(w(a)), h(w(a + 2)), R.sb(a + 4), R.sb(a + 5))); a += 6
c(f'{IA}/limites_de_z_do_chao.csv', ['tabela', 'endereco', 'x_inicial', 'z', 'inclinacao_dx', 'inclinacao_dz'], lin)
# ---- IA
j(f'{IA}/parametros_da_ia.json', dict(
    distancia_mantida_sem_vaga=dict(endereco='$19894', valores=[h(w(0x19894 + 2 * i)) for i in range(8)], nota='Indice: +$3D do objeto, renovado em $18C76. Os dois bytes de cada palavra sao lidos pelo codigo de $18F16.'),
    velocidade_por_direcao=dict(endereco='$198A4', valores=[[sw(0x198A4 + 4 * i), sw(0x198A6 + 4 * i)] for i in range(16)], nota='Pares (dx, dz) em 1/256 de pixel, indexados pelos quatro bits de direcao.'),
    vagas_de_ataque=dict(P1=['$ED5C', '$ED5D'], P2=['$ED5E', '$ED5F'], codigo='$CADC, $CB1C, $CB42, $CBA0', nota='Uma vaga por lado de cada jogador. So quem ocupa uma vaga avanca; os demais mantem distancia.'),
    registro_por_inimigo=dict(endereco='$ED60 na RAM', bytes=10, campos=['slot', 'jogador mais proximo (1/2)', 'distancia ao quadrado ate P1 (long)', 'distancia ao quadrado ate P2 (long)']),
    investida=dict(codigo='$18F48', condicao='|dZ| < 3 e |dX| >= $60'),
    ritmo=dict(codigo='$1938C e $A95A', nota='Cada inimigo so decide atacar no quadro em que (contador $EC2A e 7) = +$F do objeto.'),
    escolha_do_golpe=dict(codigo='$A95A/$AA7E (inimigo), $A98E/$A9F2 (jogador)', exige='|dZ| < 8 e |diferenca de altura| < $20',
        resultado={0: 'combo A', 1: 'combo B', 2: 'golpe com o cabo 1', 3: 'golpe com o cabo 2', 4: 'finalizador, distancia >= $20', 5: 'golpe contra caido', 6: 'agarrao, distancia < $18'})))
c(f'{IA}/estados_da_infantaria.csv', ['estado', 'rotina', 'nome'], [(i, h(v, 5), nome(v)) for i, v in enumerate(T.tabs[0x198E4] if 0x198E4 in T.tabs else [])])
# ---- transicoes
texto = lambda a: a
def le_texto(a):
    o, p = '', a
    while b(p) != 0xFF: o += '\n' if b(p) == 0 else {0x7F: ' ', 0x7D: "'", 0x7E: ',', 0x3D: '-'}.get(b(p), chr(b(p)) if 32 <= b(p) < 127 else f'<{b(p):02X}>'); p += 1
    return o
mapa = []
for f in range(5):
    s, t, m = (l(0x7460 + 12 * f + k) for k in (0, 4, 8)); pts, p = [], s
    while True:
        v = w(p)
        if v == 0xFFFF: pts.append('pausa')
        elif v & 0x8000: pts.append(f'fim ({h(v)})'); break
        else: pts.append([v >> 8, v & 255])
        p += 2
        if len(pts) > 80: break
    mapa.append(dict(indice=f, script_da_pena=h(s, 5), base_do_mapa=h(m, 5), texto=h(t, 5), narracao=le_texto(t), trajeto_coluna_linha=pts))
j(f'{TR}/mapa_entre_fases.json', mapa)
j(f'{TR}/janela.json', dict(preenche='$19AC', abre='$1A08', fecha='$19CC', motor='$1A20', passos=14, quadros_por_passo=4))
ATR = {0x75A: 'aviso do FBI', 0x710: 'titulo', 0x754: 'abertura'} | {v: f'demonstracao {i + 1}' for i, v in enumerate((0x798, 0x7A2, 0x7AC, 0x7B6, 0x7C0))} | {v: f'biografia {i + 1}' for i, v in enumerate((0x7CA, 0x7D0, 0x7D6, 0x7DC))}
atr = []
for i in range(4):
    p = l(0x2AAA + 4 * i); q = []
    while w(p) != 0xFFFF and len(q) < 20: v = l(p); q.append(dict(rotina=h(v, 5), nome=ATR.get(v, nome(v)))); p += 4
    atr.append(dict(lista=i, endereco=h(l(0x2AAA + 4 * i), 5), sequencia=q))
j(f'{TR}/modo_de_atracao.json', atr)
bio = []
for i, p in enumerate((0x36306, 0x36314, 0x36322, 0x36330)):
    d = l(p + 2); t = p + 8 + sw(p + 8); bio.append(dict(rotina=h(p, 5), blocos=h(d, 5), cortina_de_texto=h(t, 5), faixas=[dict(deslocamento=h(w(t + 6 * k)), linhas=w(t + 2 + 6 * k) + 1, colunas=w(t + 4 + 6 * k) + 1) for k in range(3 if i < 3 else 1)]))
j(f'{TR}/biografias.json', bio)
fila, p = [], 0x36CAC
while w(p) != 0xFFFF: fila.append(dict(paleta=h(b(p), 2), atraso=b(p + 1), objeto_a=nome(l(p + 2)), objeto_b=nome(l(p + 6)))); p += 10
j(f'{TR}/final.json', dict(rotina='$3652E', relogio='$EC2A', inicio_da_cena_2='$654', inicio_dos_textos='$C99', desfile=fila, texto=R.p[0x36B26:0x36B4C].decode('latin1')))
# ---- ciclos de paleta e blocos estaticos
# $37D36 espera a camera passar de X e entao faz a transicao de cores em 8 passos; $3586 copia as cores para a RAM de paleta
cic, k = [], 0
while w(0x67E90 + 4 * k) != 0xFFFF and k < 15:
    e = 0x67E90 + 4 * k
    cic.append((e, w(e), e + w(e + 2))); k += 1
sai = []
for i, (e, x, p) in enumerate(cic):
    n = w(p - 2) + 1; q = p               # as 8 cores de cada passo sao repetidas tam/8 vezes no destino
    for g in range(n):
        dst, tam = w(q), w(q + 2) + 1
        for t in range(8):
            z = q + 4 + 0x12 * t
            sai.append((i // 3 + 1, i % 3 + 1, h(x), g + 1, h(0x140000 + dst, 6), tam * 8, t + 1, w(z), ' '.join(f'{w(z + 2 + 2 * m):04X}' for m in range(8))))
        q += 0x94
c(f'{PA}/transicoes_de_paleta_das_fases.csv', ['fase', 'trecho', 'x_do_percurso', 'grupo', 'destino', 'cores', 'passo', 'duracao_em_quadros', 'valores'], sai)
bl = []
for n, a, q, base in (('aviso_fbi', 0x652FE, 2, 0), ('biografia_1', 0x6D5AE, 4, 0), ('biografia_2', 0x6DCE0, 4, 0), ('biografia_3', 0x6E218, 4, 0), ('biografia_4', 0x6E7CC, 4, 0), ('titulo', 0x64396, 4, 0), ('final', 0x6F130, 9, 0)):
    for i in range(q): bl.append((n, i + 1, h(a, 5), h(w(a)), w(a + 2) + 1, w(a + 4) + 1)); a += 6 + 2 * (w(a + 2) + 1) * (w(a + 4) + 1)
c(f'{TR}/blocos_estaticos.csv', ['tela', 'bloco', 'endereco', 'deslocamento_na_ram_de_tiles', 'linhas', 'colunas'], bl)
