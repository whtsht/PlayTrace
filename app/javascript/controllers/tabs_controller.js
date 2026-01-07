import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tab", "panel"]
  static values = {
    defaultTab: { type: String, default: "statistics" }
  }

  connect() {
    this.showTab(this.defaultTabValue)
  }

  switch(event) {
    event.preventDefault()
    const tabId = event.currentTarget.dataset.tab
    this.showTab(tabId)
  }

  showTab(tabId) {
    // すべてのタブとパネルを非アクティブに
    this.tabTargets.forEach(tab => {
      tab.classList.remove("border-cyber-green-400", "text-cyber-green-400", "bg-cyber-darker")
      tab.classList.add("border-transparent", "text-cyber-text-secondary", "hover:text-cyber-text-primary", "hover:border-cyber-border-dim")
    })

    this.panelTargets.forEach(panel => {
      panel.classList.add("hidden")
    })

    // 選択されたタブとパネルをアクティブに
    const selectedTab = this.tabTargets.find(tab => tab.dataset.tab === tabId)
    const selectedPanel = this.panelTargets.find(panel => panel.dataset.panel === tabId)

    if (selectedTab && selectedPanel) {
      selectedTab.classList.remove("border-transparent", "text-cyber-text-secondary", "hover:text-cyber-text-primary", "hover:border-cyber-border-dim")
      selectedTab.classList.add("border-cyber-green-400", "text-cyber-green-400", "bg-cyber-darker")
      selectedPanel.classList.remove("hidden")
    }
  }
}
