import requests
from bs4 import BeautifulSoup
import json
import os
from datetime import datetime

# 全局配置
TARGET_URL = 'https://cy.ncss.cn/'
DATA_DIR = '../data'
OUTPUT_JSON = os.path.join(DATA_DIR, 'competitions.json')

# 确保数据目录存在
os.makedirs(DATA_DIR, exist_ok=True)

def fetch_page(url):
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
        'Referer': TARGET_URL
    }
    try:
        response = requests.get(url, headers=headers)
        response.raise_for_status()
        return response.text
    except Exception as e:
        print(f'[!] 请求失败: {e}')
        return None

def parse_competitions(html):
    soup = BeautifulSoup(html, 'html.parser')
    competitions = []
    
    # 根据实际网站结构定位竞赛条目，以下为示例选择器，需根据真实DOM调整
    # 示例：查找包含竞赛信息的卡片或列表项
    items = soup.select('.competition-item')  # 请根据实际网站结构调整选择器
    
    if not items:
        print('[!] 未找到竞赛条目，请检查网页结构或选择器')
        return competitions
    
    for item in items:
        try:
            title = item.select_one('.title').get_text(strip=True) if item.select_one('.title') else 'N/A'
            organizer = item.select_one('.organizer').get_text(strip=True) if item.select_one('.organizer') else 'N/A'
            participants = item.select_one('.participants').get_text(strip=True) if item.select_one('.participants') else 'N/A'
            reg_start = item.select_one('.reg-start').get_text(strip=True) if item.select_one('.reg-start') else 'N/A'
            reg_end = item.select_one('.reg-end').get_text(strip=True) if item.select_one('.reg-end') else 'N/A'
            comp_time = item.select_one('.comp-time').get_text(strip=True) if item.select_one('.comp-time') else 'N/A'
            details = item.select_one('.details').get_text(strip=True) if item.select_one('.details') else 'N/A'
            link = item.select_one('a')['href'] if item.select_one('a') else 'N/A'
            if link and not link.startswith('http'):
                link = TARGET_URL + link
            
            competition = {
                'competition_name': title,
                'organizer': organizer,
                'participant_requirements': participants,
                'registration_start': reg_start,
                'registration_end': reg_end,
                'competition_time': comp_time,
                'details': details,
                'source_url': link,
                'crawl_timestamp': datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            }
            competitions.append(competition)
        except Exception as e:
            print(f'[!] 解析单个竞赛出错: {e}')
            continue
    
    return competitions

def save_to_json(data, filepath):
    try:
        with open(filepath, 'w', encoding='utf-8') as f:
            json.dump(data, f, ensure_ascii=False, indent=2)
        print(f'[+] 数据已保存至 {filepath}')
    except Exception as e:
        print(f'[!] 保存JSON失败: {e}')

def main():
    print('[*] 开始爬取全国大学生创业服务网竞赛信息...')
    html = fetch_page(TARGET_URL)
    if not html:
        return
    
    competitions = parse_competitions(html)
    if not competitions:
        print('[!] 未爬取到任何竞赛信息，请检查解析逻辑或网站结构')
        return
    
    save_to_json(competitions, OUTPUT_JSON)
    print(f'[+] 爬取完成，共获取 {len(competitions)} 条竞赛信息')

if __name__ == '__main__':
    main()
