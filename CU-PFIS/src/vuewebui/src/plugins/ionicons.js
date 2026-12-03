import { defineComponent, h, ref, watchEffect } from 'vue'

let iconsModulePromise = null
let iconsCache = null

function loadIonicons() {
  if (!iconsModulePromise) {
    iconsModulePromise = import('ionicons/icons').then((mod) => {
      iconsCache = mod
      return mod
    })
  }
  return iconsModulePromise
}

function toCamelCase(name) {
  return String(name || '')
    .trim()
    .replace(/-([a-z0-9])/gi, (_, ch) => ch.toUpperCase())
}

function extractSvg(dataUri) {
  if (typeof dataUri !== 'string') return ''
  const idx = dataUri.indexOf('<svg')
  return idx >= 0 ? dataUri.slice(idx) : ''
}

export const IonIcon = defineComponent({
  name: 'IonIcon',
  props: {
    icon: {
      type: [String, Object, Function, Array],
      default: '',
    },
    tag: {
      type: [String, Object, Function],
      default: 'i',
    },
  },
  setup(props) {
    const svgHtml = ref('')

    watchEffect((onCleanup) => {
      let cancelled = false
      onCleanup(() => {
        cancelled = true
      })

      const raw = typeof props.icon === 'string' ? props.icon.trim() : ''
      if (!raw) {
        svgHtml.value = ''
        return
      }

      if (raw.startsWith('data:image/svg+xml')) {
        svgHtml.value = extractSvg(raw)
        return
      }

      const key = toCamelCase(raw)
      if (iconsCache) {
        svgHtml.value = Object.prototype.hasOwnProperty.call(iconsCache, key)
          ? extractSvg(iconsCache[key])
          : ''
        return
      }

      loadIonicons().then((mod) => {
        if (cancelled) return
        svgHtml.value = Object.prototype.hasOwnProperty.call(mod, key)
          ? extractSvg(mod[key])
          : ''
      })
    })

    return () =>
      h(props.tag, {
        innerHTML: svgHtml.value,
      })
  },
})

export const ion = {
  component: IonIcon,
}
