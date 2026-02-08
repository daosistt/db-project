import matplotlib.pyplot as plt
import seaborn as sns
import pandas as pd

from connection import Connection

def analyze_data(conn : Connection) -> None:
    """Distribution of ticket prices by month"""
    df_tickets = pd.read_sql("""
        SELECT price, EXTRACT(MONTH FROM purchase_date) as month 
        FROM rsystem.tickets
    """, conn.engine)
    
    plt.figure(figsize=(10, 5))
    sns.boxplot(x='month', y='price', data=df_tickets)
    plt.title('Distribution of ticket prices by month')
    plt.savefig('ticket.png', dpi=600)
    plt.close()



    """Distribution of passenger age"""
    df_passengers = pd.read_sql("""
        SELECT age FROM rsystem.passengers
    """, conn.engine)
    
    plt.figure(figsize=(10, 5))
    sns.histplot(df_passengers['age'], bins=10, kde=True)
    plt.title('Distribution of passenger age')
    plt.savefig('age.png', dpi=600)
    plt.close()



    """Distribution of profit by companies"""
    df_profit = pd.read_sql("""
        SELECT c.name, SUM(p.profit) as profit
        FROM rsystem.companies c
        JOIN rsystem.company_routes cr ON c.id = cr.company_id
        JOIN rsystem.products p ON cr.product_id = p.id
        GROUP BY c.name
        HAVING SUM(p.profit) > 0
        ORDER BY profit DESC
    """, conn.engine)
        
    fig, ax = plt.subplots(figsize=(10, 8))
    df_profit.set_index('name')['profit'].plot.pie(
        autopct=lambda p: f'{p:.1f}%\n({p*sum(df_profit["profit"])/100:,.0f})',
        startangle=90,
        counterclock=False,
        wedgeprops={'linewidth': 1, 'edgecolor': 'white'},
        textprops={'fontsize': 10},
        ax=ax
    )
        
    ax.set_title('Distribution of Profit by Companies', pad=20)
    ax.set_ylabel('')
    plt.tight_layout()
    plt.savefig('profit.png', dpi=600)
    plt.close()