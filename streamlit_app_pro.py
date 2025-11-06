import streamlit as st
import pandas as pd
from datetime import datetime

st.set_page_config(page_title="Calculadora IVA / CBS / IBS - PRO", layout="wide")
st.title("Calculadora Profissional de IVA / CBS / IBS")

st.sidebar.header("Configurações")
valor = st.sidebar.number_input("Valor Bruto (R$)", min_value=0.0, value=10000.0, step=100.0, format="%.2f")
iva = st.sidebar.number_input("IVA (%)", min_value=0.0, value=25.0, step=0.1, format="%.2f")
cbs = st.sidebar.number_input("CBS (%)", min_value=0.0, value=1.2, step=0.01, format="%.2f")
ibs = st.sidebar.number_input("IBS (%)", min_value=0.0, value=12.0, step=0.1, format="%.2f")
desconto = st.sidebar.number_input("Desconto (R$)", min_value=0.0, value=0.0, step=1.0, format="%.2f")
uf = st.sidebar.selectbox("UF", ["SP","RJ","MG","BA"])

if st.sidebar.button("Calcular"):
    total_iva = valor * iva / 100
    total_cbs = valor * cbs / 100
    total_ibs = valor * ibs / 100
    total_impostos = total_iva + total_cbs + total_ibs
    valor_liquido = valor - total_impostos - desconto

    col1, col2, col3, col4 = st.columns(4)
    col1.metric("Total IVA (R$)", f"{total_iva:,.2f}")
    col2.metric("Total CBS (R$)", f"{total_cbs:,.2f}")
    col3.metric("Total IBS (R$)", f"{total_ibs:,.2f}")
    col4.metric("Valor Líquido (R$)", f"{valor_liquido:,.2f}")

    df = pd.DataFrame({
        "Tributo": ["IVA", "CBS", "IBS"],
        "Valor (R$)": [total_iva, total_cbs, total_ibs]
    })
    st.bar_chart(df.set_index("Tributo"))
