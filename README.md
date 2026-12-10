# Alfred workflow - Obsidian Vault Opener
![GitHub stars](https://img.shields.io/github/stars/inchans/alfred-obsidian-vault-opener?style=flat&logo=apachespark)
![GitHub all releases](https://img.shields.io/github/downloads/inchanS/alfred-obsidian-vault-opener/total?logo=github) ![GitHub release (latest by date)](https://img.shields.io/github/v/release/inchanS/alfred-obsidian-vault-opener?logo=rocket)  ![GitHub](https://img.shields.io/github/license/inchanS/alfred-obsidian-vault-opener)


여러개의 vault를 필요에 따라 사용할 때마다 번거로워 간단하게 구현하였습니다.  

Obsidian에서 여러 vault 사용시 알프레드 호출창에서 **vault를 선택하여 열수 있습니다.**   

![preview](/assets/obsidian-vault-opener.gif)  

> 만약 앱 종료 이후, 최초 실행시에는 Obsidian 앱 특성상 마지막에 열었던 vault와 함께 선택한 vault가 열리게 됩니다.  
> 이는 Electron 앱 특성으로 인한 제약사항입니다. 

### 다운로드
https://github.com/inchanS/alfred-obsidian-vault-opener/releases/latest  

### 사용방법
1. 알프레드 호출창에서 `ob`라고 입력 후, 스페이스 바를 누르면 모든 vault 목록이 나타납니다.
2. 이후 사용하고자 하는 vault 이름을 타이핑하여 입력하면 필터링되어 목록 중 해당볼트가 추려져 나타납니다.
   (vault 목록에서 화살표 키를 이용하여 이동, 선택할 수도 있습니다.)


### 볼트 목록 자동 연동
Obsidian의 설정 파일(`~/Library/Application Support/obsidian/obsidian.json`)에서 등록된 볼트 목록을 자동으로 읽어옵니다.  
별도로 `Configure Workflow...`에서 볼트 목록을 수동 입력할 필요가 없으며, 최근 사용한 볼트 순으로 정렬되어 표시됩니다.

- 대소문자 구분 없이 볼트 이름으로 검색할 수 있습니다.
- 공백, 한글, 특수문자가 포함된 볼트나 같은 이름의 볼트도 고유 Vault ID를 통해 정확하게 열립니다.
