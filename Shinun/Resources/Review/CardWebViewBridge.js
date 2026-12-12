<!DOCTYPE html>
<html class="__SHINUN_HTML_CLASS__" data-bs-theme="__SHINUN_COLOR_SCHEME__">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
__SHINUN_BASE_TAG__
<style>
    :root {
        color-scheme: __SHINUN_COLOR_SCHEME__;
        --shinun-default-card-bg: __SHINUN_DEFAULT_CARD_BG__;
        --shinun-default-card-fg: __SHINUN_TEXT_COLOR__;
    }
    html, body {
        background: transparent;
        overflow-x: hidden;
        -webkit-text-size-adjust: 100%;
        text-size-adjust: 100%;
    }
    body {
        font-family: -apple-system, system-ui;
        font-size: 18px; line-height: 1.5;
        color: var(--shinun-default-card-fg); background: var(--shinun-default-card-bg);
        padding: 0 0 var(--shinun-body-padding-bottom, 16px);
        margin: 20px; min-height: calc(100vh - 40px); box-sizing: border-box; text-align: center;
        overflow-wrap: break-word;
        background-size: cover;
        background-repeat: no-repeat;
        background-position: top;
        background-attachment: fixed;
    }
    body.shinun-centered { display: flex; align-items: center; justify-content: center; min-height: calc(100vh - 40px); }
    .card-frame {
        width: 100%; box-sizing: border-box;
        overflow-x: auto;
        min-width: 0;
        padding-bottom: var(--shinun-card-padding-bottom, 0px);
    }
    hr { border: none; border-top: 1px solid __SHINUN_HR_COLOR__; margin: 16px 0; }
    ruby {
        ruby-position: over;
        line-height: normal;
    }
    ruby rt {
        font-size: 0.58em;
        line-height: 1;
    }
    img { max-width: 100%; max-height: 95vh; height: auto; border-radius: 8px; }
    li { text-align: start; }
    pre { text-align: left; }
    .sound-btn { display: inline-flex; align-items: center; justify-content: center; margin: 4px; }
    .sound-btn audio { display: none; }
    #typeans {
        width: 100%; box-sizing: border-box; line-height: 1.75;
        padding: 10px 12px; border-radius: 10px;
        border: 1px solid __SHINUN_TYPE_BORDER_COLOR__; background: __SHINUN_TYPE_BG_COLOR__;
        color: inherit; outline: none;
    }
    #typeans:focus {
        border-color: __SHINUN_TYPE_FOCUS_BORDER__;
        box-shadow: 0 0 0 3px __SHINUN_TYPE_FOCUS_SHADOW__;
    }
    code#typeans {
        display: inline-block; white-space: pre-wrap;
        font-family: ui-monospace, SFMono-Regular, Menlo, monospace;
        font-size: 0.95em; line-height: 1.75; padding: 10px 12px;
        font-variant-ligatures: none;
        border-radius: 10px; background: __SHINUN_TYPE_CODE_BG__;
    }
    .typeGood { background: #afa; color: black; }
    .typeBad { color: black; background: #faa; }
    .typeMissed { color: black; background: #ccc; }
    #typearrow { opacity: 0.7; }
    .replay-button {
        text-decoration: none; display: inline-flex; vertical-align: middle; margin: 3px;
    }
    .replay-btn {
        background: transparent; border: none; color: inherit; padding: 0;
        line-height: 0; cursor: pointer; display: inline-flex;
        align-items: center; justify-content: center;
        flex: 0 0 auto; min-width: 40px; min-height: 40px;
        box-shadow: none; outline: none;
        -webkit-tap-highlight-color: transparent; appearance: none;
    }
    .replay-btn:active { opacity: 0.7; }
    .replay-btn .shinun-inline-icon {
        width: 28px; height: 28px; display: block;
        max-width: none; max-height: none;
        margin: 0; padding: 0;
        border: 0 !important; border-radius: 0 !important;
        background: transparent !important; box-shadow: none !important;
        object-fit: contain;
    }
    video { max-width: 100%; height: auto; border-radius: 8px; margin: 8px 0; }
    .drawing { zoom: 50%; }
    .cloze:not([data-shape]) { display: inline !important; font-weight: 600; color: #1565c0; }
    .cloze-inactive:not([data-shape]),
    .cloze-highlight:not([data-shape]) { display: inline !important; }
    .cloze[data-shape], .cloze-inactive[data-shape], .cloze-highlight[data-shape] { display: none; }
    #image-occlusion-container { position: relative; display: inline-block; line-height: 0; }
    #image-occlusion-canvas {
        position: absolute; top: 0; left: 0;
        pointer-events: auto; cursor: pointer; border-radius: 8px;
    }
    .missing-media {
        display: inline-block; background: rgba(255,60,60,0.15);
        border: 1px dashed rgba(255,60,60,0.5); border-radius: 6px;
        padding: 6px 10px; margin: 4px; font-size: 13px;
        color: __SHINUN_MISSING_MEDIA_COLOR__;
    }
    body.nightMode,
    body.night_mode,
    .nightMode.card,
    .night_mode.card,
    .nightMode .card,
    .night_mode .card {
        color: #f5f5f5;
        background-color: #111111;
    }
    .nightMode .latex, .night_mode .latex { filter: invert(100%); }
    .nightMode img.drawing, .night_mode img.drawing { filter: invert(1) hue-rotate(180deg); }
    .nightMode .cloze:not([data-shape]) { color: #8fb8ff; }
    .night_mode .cloze:not([data-shape]) { color: #8fb8ff; }
    .nightMode a, .nightMode a:visited, .nightMode a:active { color: #8fb8ff; }
    .night_mode a, .night_mode a:visited, .night_mode a:active { color: #8fb8ff; }
</style>
<style id="shinun-card-css"></style>
<script>
// ── Globals ──────────────────────────────────────────────────────────
var PLAY_ICON_HTML = __SHINUN_PLAY_ICON_LITERAL__;
var PAUSE_ICON_HTML = __SHINUN_PAUSE_ICON_LITERAL__;
var MATHJAX_CONFIG_SCRIPT_URL = __SHINUN_MATHJAX_CONFIG_URL__;
var MATHJAX_CORE_SCRIPT_URL = __SHINUN_MATHJAX_CORE_URL__;
window.__shinunAudioPlaying = false;
window.onUpdateHook = [];
window.onShownHook = [];
window.__shinunUpdateQueue = Promise.resolve();
window.__shinunMathJaxLoadPromise = null;
var shinunPreloadTemplate = document.createElement('template');
var shinunPreloadDoc = document.implementation.createHTMLDocument('');
var shinunFontURLPattern = /url\s*\(\s*(["']?)(\S.*?)\1\s*\)/g;
var shinunCachedFonts = new Set();

// ── Card state ──────────────────────────────────────────────────────
window.__shinunCardState = {};

function shinunCardState() { return window.__shinunCardState || {}; }
function shinunAutoplayEnabled() { return !!(shinunCardState().autoplayEnabled); }
function shinunIsAnswerSide() { return !!(shinunCardState().isAnswerSide); }
function shinunLookupPopupEnabled() { return !!(shinunCardState().lookupPopupEnabled); }
function shinunReplayModeValue() { return shinunCardState().replayMode || 'question'; }
function shinunPrefetchHTMLValue() { return shinunCardState().prefetchHTML || ''; }

function shinunApplyCardState(state) {
    window.__shinunCardState = Object.assign({}, window.__shinunCardState || {}, state || {});
    var s = shinunCardState();
    var qa = document.getElementById('qa');
    document.body.className = s.bodyClass || document.body.className;
    document.body.style.setProperty('--shinun-body-padding-bottom', (s.bodyPaddingBottom || 16) + 'px');
    document.body.classList.toggle('shinun-centered', !s.alignTop);
    if (qa) qa.style.setProperty('--shinun-card-padding-bottom', (s.cardPaddingBottom || 0) + 'px');
}

// ===== Lookup (tap → shinunLookupText) =====
// Extraction itself is window.shinunLookup from LookupExtraction.js (shared
// with the EPUB reader, injected by CardWebView). This only decides whether
// a tap on a card should look anything up at all.
function shinunCardLookupPayloadAt(x, y, scanLength) {
    if (!shinunLookupPopupEnabled() || !window.shinunLookup) return null;
    var selection = window.getSelection();
    if (selection && selection.toString().length > 0) return null;
    var target = document.elementFromPoint(x, y);
    if (!target) return null;
    if (target.closest('a, button, input, textarea, select, option, [contenteditable], .replay-button, .replay-btn, .sound-btn, #image-occlusion-canvas')) {
        return null;
    }
    return window.shinunLookup.payloadAt(x, y, scanLength);
}

document.addEventListener('click', function(event) {
    var state = shinunCardState();
    if (state.renderedAt && Date.now() - state.renderedAt < 300) return;
    var payload = shinunCardLookupPayloadAt(event.clientX, event.clientY, state.dictionaryScanLength);
    if (!payload) return;
    try { window.webkit.messageHandlers.shinunLookupText.postMessage(payload); } catch(e) {}
}, false);

function shinunSetCardCSS(cssText) {
    var style = document.getElementById('shinun-card-css');
    if (!style) return;
    var next = cssText || '';
    if (style.textContent === next) return;
    style.textContent = next;
}

// ── Resource preloading ──────────────────────────────────────────────
function shinunLoadPreloadResource(element) {
    return new Promise(function(resolve) {
        function finish() { resolve(); if (element.parentNode) element.parentNode.removeChild(element); }
        element.addEventListener('load', finish);
        element.addEventListener('error', finish);
        document.head.appendChild(element);
    });
}
function shinunCreatePreloadLink(href, asType) {
    var link = document.createElement('link');
    link.rel = 'preload'; link.href = href; link.as = asType;
    if (asType === 'font') link.crossOrigin = '';
    return link;
}
function shinunPreloadImage(img) {
    if (!img.getAttribute('decoding')) img.decoding = 'async';
    return img.complete ? Promise.resolve() : new Promise(function(resolve) {
        img.addEventListener('load', function() { resolve(); });
        img.addEventListener('error', function() { resolve(); });
    });
}
function shinunPreloadImages(fragment) {
    return Array.from(fragment.querySelectorAll('img[src]')).map(function(existing) {
        try {
            var img = new Image();
            img.src = new URL(existing.getAttribute('src') || '', document.baseURI).toString();
            return shinunPreloadImage(img);
        } catch(e) { return Promise.resolve(); }
    });
}
function shinunAllImagesLoaded() {
    return Promise.all(Array.from(document.getElementsByTagName('img')).map(shinunPreloadImage));
}
function shinunPreloadStyleSheets(fragment) {
    return Array.from(fragment.querySelectorAll('style, link')).filter(function(css) {
        return (css.tagName === 'STYLE' && (css.innerHTML || '').includes('@import'))
            || (css.tagName === 'LINK' && css.rel === 'stylesheet');
    }).map(function(css) { css.media = 'print'; return shinunLoadPreloadResource(css); });
}
function shinunExtractFontURLs(style) {
    shinunPreloadDoc.head.innerHTML = '';
    shinunPreloadDoc.head.appendChild(style);
    var urls = [];
    try {
        if (style.sheet) {
            Array.from(style.sheet.cssRules || []).forEach(function(rule) {
                if (typeof CSSFontFaceRule !== 'undefined' && rule instanceof CSSFontFaceRule) {
                    var src = rule.style.getPropertyValue('src');
                    var matches = src.matchAll(shinunFontURLPattern);
                    for (var m of matches) { if (m[2]) urls.push(m[2]); }
                }
            });
        }
    } catch(e) {}
    return urls;
}
function shinunPreloadFonts(fragment) {
    var fontURLs = [];
    Array.from(fragment.querySelectorAll('style')).forEach(function(s) {
        fontURLs.push.apply(fontURLs, shinunExtractFontURLs(s));
    });
    return fontURLs.filter(function(url) {
        if (!url || shinunCachedFonts.has(url)) return false;
        shinunCachedFonts.add(url);
        return true;
    }).map(function(url) { return shinunLoadPreloadResource(shinunCreatePreloadLink(url, 'font')); });
}
async function shinunPreloadResources(html) {
    try {
        shinunPreloadTemplate.innerHTML = html || '';
        var fragment = shinunPreloadTemplate.content;
        var styleSheets = shinunPreloadStyleSheets(fragment.cloneNode(true));
        var images = shinunPreloadImages(fragment.cloneNode(true));
        var fonts = shinunPreloadFonts(fragment.cloneNode(true));
        var timeout = fonts.length ? 800 : styleSheets.length ? 500 : images.length ? 200 : 0;
        if (!timeout) return;
        await Promise.race([
            Promise.all(styleSheets.concat(images, fonts)),
            new Promise(function(resolve) { window.setTimeout(resolve, timeout); })
        ]);
    } catch(e) { console.error('Preload failed', e); }
}

// ===== MathJax loader =====
function shinunTrimMathJaxText(text) {
    return (text || '')
        .replace(/<br[ ]*\/?>/gi, '\n')
        .replace(/^\n*/, '')
        .replace(/\n*$/, '');
}

function shinunNormalizeMathJaxMarkup(html) {
    return (html || '').replace(
        /<anki-mathjax(?:[^>]*?block="(.*?)")?[^>]*?>([\s\S]*?)<\/anki-mathjax>/gi,
        function(_match, block, text) {
            var trimmed = shinunTrimMathJaxText(text);
            return (typeof block === 'string' && block !== 'false')
                ? '\\[' + trimmed + '\\]'
                : '\\(' + trimmed + '\\)';
        }
    );
}

function shinunContainsMathJaxMarkup(html) {
    var source = html || '';
    return source.includes('\\(') || source.includes('\\[');
}

function shinunLoadMathJaxScript(kind, src) {
    return new Promise(function(resolve) {
        var existing = document.querySelector('script[data-shinun-mathjax="' + kind + '"]');
        if (existing) {
            if (existing.dataset.shinunLoaded === '1') {
                resolve();
                return;
            }
            existing.addEventListener('load', function() {
                existing.dataset.shinunLoaded = '1';
                resolve();
            }, { once: true });
            existing.addEventListener('error', function() {
                resolve();
            }, { once: true });
            return;
        }

        var script = document.createElement('script');
        script.src = src;
        script.async = false;
        script.setAttribute('data-shinun-mathjax', kind);
        script.addEventListener('load', function() {
            script.dataset.shinunLoaded = '1';
            resolve();
        }, { once: true });
        script.addEventListener('error', function() {
            resolve();
        }, { once: true });
        document.head.appendChild(script);
    });
}

async function shinunWaitForMathJax(timeout) {
    var deadline = Date.now() + (timeout || 0);
    while (Date.now() <= deadline) {
        var mathJax = window.MathJax;
        if (mathJax
            && mathJax.startup
            && mathJax.startup.promise
            && typeof mathJax.typesetPromise === 'function') {
            try {
                await mathJax.startup.promise;
            } catch (error) {
                console.error('MathJax startup failed', error);
                return null;
            }
            return mathJax;
        }
        await new Promise(function(resolve) { window.setTimeout(resolve, 25); });
    }
    return null;
}

async function shinunEnsureMathJaxReady(timeout) {
    var readyMathJax = await shinunWaitForMathJax(0);
    if (readyMathJax) {
        return readyMathJax;
    }

    if (!window.__shinunMathJaxLoadPromise) {
        window.__shinunMathJaxLoadPromise = (async function() {
            await shinunLoadMathJaxScript('config', MATHJAX_CONFIG_SCRIPT_URL);
            await shinunLoadMathJaxScript('core', MATHJAX_CORE_SCRIPT_URL);
            return await shinunWaitForMathJax(timeout || 1500);
        })().catch(function(error) {
            console.error('MathJax load failed', error);
            window.__shinunMathJaxLoadPromise = null;
            return null;
        });
    }

    return await window.__shinunMathJaxLoadPromise;
}

// ── Hooks ────────────────────────────────────────────────────────────
function shinunRunHooks(hooks) {
    if (!Array.isArray(hooks)) return Promise.resolve([]);
    var promises = [];
    hooks.forEach(function(hook) {
        try { if (typeof hook === 'function') promises.push(hook()); }
        catch(e) { console.error('Hook failed', e); }
    });
    return Promise.allSettled(promises);
}

// ===== Theme color =====
// Read the visible card/template background first. Do not add an
// isDarkMode-only DOM background fallback before this function runs,
// or the reported chrome color will come from the wrapper instead of
// the card template itself.
function shinunResolveCardBackground() {
    var candidates = [
        document.querySelector('.card'),
        document.getElementById('qa'),
        document.body,
        document.documentElement,
    ];
    for (var i = 0; i < candidates.length; i++) {
        var el = candidates[i];
        if (!el) continue;
        var bg = window.getComputedStyle(el).backgroundColor;
        if (bg && bg !== 'transparent' && bg !== 'rgba(0, 0, 0, 0)') {
            return bg;
        }
    }
    return window.getComputedStyle(document.body).backgroundColor || 'rgba(0, 0, 0, 0)';
}

function shinunParseCssColor(color) {
    if (!color) return null;
    var rgba = color.match(/rgba?\((\d+),\s*(\d+),\s*(\d+)(?:,\s*([\d.]+))?\)/i);
    if (!rgba) return null;
    return {
        r: parseInt(rgba[1], 10) || 0,
        g: parseInt(rgba[2], 10) || 0,
        b: parseInt(rgba[3], 10) || 0,
        a: rgba[4] == null ? 1 : (parseFloat(rgba[4]) || 0),
    };
}

function shinunReportCardTheme() {
    try {
        var bg = shinunResolveCardBackground();
        var parsed = shinunParseCssColor(bg);
        // Transparent cards have no explicit surface color to sample, so
        // keep the toolbar scheme aligned with the current page theme.
        var isDark = document.documentElement.getAttribute('data-bs-theme') === 'dark';
        if (parsed && parsed.a > 0) {
            var r = parsed.r || 0;
            var g = parsed.g || 0;
            var b = parsed.b || 0;
            var luminance = (0.2126 * r + 0.7152 * g + 0.0722 * b) / 255;
            isDark = luminance < 0.55;
        }
        window.webkit.messageHandlers.shinunCardTheme.postMessage({
            backgroundColor: bg,
            isDark: isDark,
        });
    } catch(e) {
        console.error('Theme report failed', e);
    }
}

function shinunScheduleCardThemeReport() {
    shinunReportCardTheme();
    window.requestAnimationFrame(function() {
        shinunReportCardTheme();
    });
    window.setTimeout(function() {
        shinunReportCardTheme();
    }, 120);
    shinunAllImagesLoaded().then(function() {
        window.requestAnimationFrame(function() {
            shinunReportCardTheme();
        });
    });
}

// ── Script re-execution (mirrors upstream replaceScript) ─────────────
function shinunReplaceScript(oldScript) {
    return new Promise(function(resolve) {
        var newScript = document.createElement('script');
        var mustWaitForNetwork = !!oldScript.getAttribute('src');
        oldScript.getAttributeNames().forEach(function(name) {
            if (name === 'type' || name === 'data-shinun-card-script') return;
            var v = oldScript.getAttribute(name);
            if (v !== null) newScript.setAttribute(name, v);
        });
        newScript.addEventListener('load', function() { resolve(); });
        newScript.addEventListener('error', function() { resolve(); });
        newScript.appendChild(document.createTextNode(oldScript.textContent || ''));
        oldScript.replaceWith(newScript);
        if (!mustWaitForNetwork) resolve();
    });
}
function shinunClearDynamicHeadResources() {
    document.head.querySelectorAll('[data-shinun-card-head-resource="1"]').forEach(function(node) {
        node.remove();
    });
}
function shinunHoistDynamicHeadResources(element) {
    shinunClearDynamicHeadResources();
    Array.from(element.querySelectorAll('style, link[rel~="stylesheet"]')).forEach(function(resource) {
        var clone = resource.cloneNode(true);
        clone.setAttribute('data-shinun-card-head-resource', '1');
        document.head.appendChild(clone);
        resource.remove();
    });
}
async function shinunSetInnerHTML(element, html) {
    // Pause & drain video elements first (mirrors upstream setInnerHTML)
    Array.from(element.getElementsByTagName('video')).forEach(function(v) {
        v.pause();
        while (v.firstChild) v.removeChild(v.firstChild);
        v.load();
    });
    element.innerHTML = html;
    shinunHoistDynamicHeadResources(element);
    for (var script of Array.from(element.getElementsByTagName('script'))) {
        await shinunReplaceScript(script);
    }
}

// ===== Audio replay =====
function setAudioButtonState(btn, state) {
    if (!btn) return;
    btn.innerHTML = state === 'pause' ? PAUSE_ICON_HTML : PLAY_ICON_HTML;
}
function notifyAudioState(isPlaying) {
    window.__shinunAudioPlaying = !!isPlaying;
    try { window.webkit.messageHandlers.shinunAudioState.postMessage(window.__shinunAudioPlaying); } catch(e) {}
}
function shinunStopTts() {
    try { window.webkit.messageHandlers.shinunStopTts.postMessage(null); } catch(e) {}
}
window.shinunStopTts = shinunStopTts;
// Shared hidden queue player. WKWebView's per-element <audio>.play() loses
// the autoplay chain when fields embed multiple [sound:] tags; routing the
// whole queue through one element keeps autoplay stable across iOS.
function shinunQueuePlayer() {
    var player = document.getElementById('shinun-audio-queue-player');
    if (player) return player;
    player = document.createElement('audio');
    player.id = 'shinun-audio-queue-player';
    player.preload = 'auto';
    player.style.display = 'none';
    document.body.appendChild(player);
    return player;
}
// Exclude the internal queue player from "template-managed media" detection
// so its presence on the page doesn't make us skip autoplay.
function shinunHasTemplateManagedMedia() {
    return document.querySelector('audio:not(.anki-sound-audio):not(#shinun-audio-queue-player), video') !== null;
}
var shinunReplayGeneration = 0;
var shinunPendingTts = null;
function stopAllSystemAudio() {
    shinunReplayGeneration++;
    shinunPendingTts = null;
    shinunStopTts();
    document.querySelectorAll('.tts-btn').forEach(function(btn) { setAudioButtonState(btn, 'play'); });
    document.querySelectorAll('.anki-sound-audio').forEach(function(a) {
        if (!a.paused) a.pause();
        a.currentTime = 0;
        setAudioButtonState(a.nextElementSibling, 'play');
        a.onended = null;
    });
    var queuePlayer = document.getElementById('shinun-audio-queue-player');
    if (queuePlayer) {
        queuePlayer.pause();
        queuePlayer.currentTime = 0;
        queuePlayer.onended = null;
        queuePlayer.onerror = null;
        queuePlayer.removeAttribute('src');
        queuePlayer.load();
    }
    notifyAudioState(false);
}
window.shinunStopAllAudio = stopAllSystemAudio;
function shinunReplayItems() {
    return Array.from(document.querySelectorAll('.anki-sound-audio, .tts-btn'));
}
function shinunReplayKey(item) {
    return item.matches('.tts-btn')
        ? JSON.stringify(['tts', item.dataset.ttsText, item.dataset.ttsLang, item.dataset.ttsVoices, item.dataset.ttsSpeed])
        : item.getAttribute('src') || '';
}
function collectAudioQueue(mode) {
    var all = shinunReplayItems();
    if (mode === 'question' || mode === 'answerWithQuestion') return all;
    // answerOnly: exclude audio already played on the question side. Handles
    // back-template audio fields placed before <hr id=answer> (e.g. {{发音}}
    // between {{FrontSide}} and the marker) which the pure DOM-position
    // filter would otherwise miss.
    var questionSrcs = window.__shinunQuestionAudioSrcs;
    if (questionSrcs && questionSrcs.size > 0) {
        var newAudio = all.filter(function(a) {
            var src = shinunReplayKey(a);
            return src && !questionSrcs.has(src);
        });
        return newAudio.length > 0 ? newAudio : all;
    }
    // Fallback when question srcs aren't recorded yet.
    var marker = document.getElementById('answer');
    if (!marker) return all;
    var after = all.filter(function(a) {
        return !!(marker.compareDocumentPosition(a) & Node.DOCUMENT_POSITION_FOLLOWING);
    });
    return after.length > 0 ? after : all;
}
function splitAudioQueue() {
    var all = shinunReplayItems();
    var marker = document.getElementById('answer');
    if (!marker) return { question: all, answer: all };
    var answer = all.filter(function(a) {
        return !!(marker.compareDocumentPosition(a) & Node.DOCUMENT_POSITION_FOLLOWING);
    });
    var question = all.filter(function(a) {
        return !(marker.compareDocumentPosition(a) & Node.DOCUMENT_POSITION_FOLLOWING);
    });
    return {
        question: question.length ? question : all,
        answer: answer.length ? answer : all
    };
}
function shinunStartTts(btn, requestID, finished) {
    shinunPendingTts = { requestID: requestID, finished: finished, btn: btn };
    // The native delegate reports speech state; keep the web replay state in sync.
    window.__shinunAudioPlaying = true;
    try {
        window.webkit.messageHandlers.shinunSpeakTts.postMessage({
            text: btn.dataset.ttsText || '',
            lang: btn.dataset.ttsLang || '',
            voices: btn.dataset.ttsVoices || '',
            speed: btn.dataset.ttsSpeed || '',
            requestID: requestID
        });
    } catch(e) { shinunPendingTts = null; finished(); }
}
function replaySequential(queue) {
    stopAllSystemAudio();
    if (!queue || !queue.length) return;
    var idx = 0;
    var currentBtn = null;
    var player = shinunQueuePlayer();
    var generation = shinunReplayGeneration;
    function clearCurrentButton() {
        if (!currentBtn) return;
        setAudioButtonState(currentBtn, 'play');
        currentBtn = null;
    }
    function playNext() {
        if (generation !== shinunReplayGeneration) return;
        clearCurrentButton();
        if (idx >= queue.length) { notifyAudioState(false); return; }
        var audio = queue[idx];
        var index = idx;
        function finished() {
            if (generation !== shinunReplayGeneration || idx !== index) return;
            idx++;
            playNext();
        }
        if (audio.matches('.tts-btn')) {
            if (!(audio.dataset.ttsText || '').trim()) { finished(); return; }
            currentBtn = audio;
            setAudioButtonState(currentBtn, 'pause');
            shinunStartTts(audio, generation + ':' + idx, finished);
            return;
        }
        var src = audio.currentSrc || audio.src;
        if (!src) { finished(); return; }
        currentBtn = audio.nextElementSibling;
        setAudioButtonState(currentBtn, 'pause');
        notifyAudioState(true);
        player.onended = finished;
        player.onerror = finished;
        player.src = src;
        player.currentTime = 0;
        player.play().catch(finished);
    }
    playNext();
}
window.shinunTtsFinished = function(requestID) {
    if (!shinunPendingTts || shinunPendingTts.requestID !== requestID) return false;
    var finished = shinunPendingTts.finished;
    shinunPendingTts = null;
    finished();
    return true;
};
function shinunReplayAll(mode) {
    if (shinunHasTemplateManagedMedia()) return;
    replaySequential(collectAudioQueue(mode));
}
window.shinunReplayAll = shinunReplayAll;
function shinunPlayAudioElement(audio) {
    if (!audio) return false;
    if (audio.matches('.tts-btn')) return shinunSpeakTts(audio);
    var btn = audio.nextElementSibling;
    // Toggle: if this element is currently playing, pause it and flip icon.
    // Diverges from fork's replay-only behavior so the pause icon is functional.
    if (!audio.paused) {
        audio.pause();
        setAudioButtonState(btn, 'play');
        notifyAudioState(false);
        return false;
    }
    stopAllSystemAudio(); notifyAudioState(true);
    audio.currentTime = 0;
    audio.play().catch(function() { setAudioButtonState(btn, 'play'); notifyAudioState(false); });
    setAudioButtonState(btn, 'pause');
    audio.onended = function() { setAudioButtonState(btn, 'play'); notifyAudioState(false); };
    return false;
}
function playSound(btn) { return shinunPlayAudioElement(btn ? btn.previousElementSibling : null); }
window.playSound = playSound; globalThis.playSound = playSound;

// ── pycmd (compat shim) ──────────────────────────────────────────────
function pycmd(command) {
    if (!command || typeof command !== 'string') return false;
    if (command === 'replay') { shinunReplayAll(shinunReplayModeValue()); return false; }
    // Anki's reviewer reveals the answer with pycmd('ans'); card templates that
    // drive their own answer flow rely on it. Forward to the native session.
    if (command === 'ans' || command === 'showans') {
        try { window.webkit.messageHandlers.shinunShowAnswer.postMessage(''); } catch(e) {}
        return false;
    }
    if (command.startsWith('play:')) {
        var parts = command.split(':');
        var side = parts[1];
        var index = parseInt(parts[2] || '0', 10);
        if (Number.isNaN(index) || index < 0) return false;
        var queues = splitAudioQueue();
        return shinunPlayAudioElement((side === 'a' ? queues.answer : queues.question)[index]);
    }
    return false;
}
globalThis.pycmd = pycmd; window.pycmd = pycmd;

// ===== Link interceptor =====
function postOpenLink(rawHref) {
    if (!rawHref) return;
    var resolved = rawHref;
    try { resolved = new URL(rawHref, document.baseURI).toString(); } catch(e) {}
    try { window.webkit.messageHandlers.shinunOpenLink.postMessage(resolved); } catch(e) {}
}
document.addEventListener('click', function(event) {
    var anchor = event.target && event.target.closest ? event.target.closest('a[href]') : null;
    if (!anchor) return;
    var href = anchor.getAttribute('href');
    if (!href || href.startsWith('#') || href.startsWith('javascript:')) return;
    event.preventDefault();
    postOpenLink(anchor.href || href);
});
window.open = function(url) { postOpenLink(url); return null; };

// ===== TTS =====
function shinunSpeakTts(btn) {
    if (!btn) return false;
    if (shinunPendingTts && shinunPendingTts.btn === btn) { stopAllSystemAudio(); return false; }
    replaySequential([btn]);
    return false;
}
window.shinunSpeakTts = shinunSpeakTts; globalThis.shinunSpeakTts = shinunSpeakTts;

// ===== Typed-answer reader =====
function shinunGetTypedAnswer() {
    var input = document.getElementById('typeans');
    return input ? input.value : null;
}
window.shinunGetTypedAnswer = shinunGetTypedAnswer;
window.getTypedAnswer = shinunGetTypedAnswer;
globalThis.getTypedAnswer = shinunGetTypedAnswer;
function shinunSubmitTypedAnswer() {
    try { window.webkit.messageHandlers.shinunSubmitTypedAnswer.postMessage(shinunGetTypedAnswer()); } catch(e) {}
}
window.shinunSubmitTypedAnswer = shinunSubmitTypedAnswer;
function shinunEnsureTypedAnswerVisible() {
    var input = document.getElementById('typeans');
    if (!input) return;
    try { input.scrollIntoView({ block: 'center', inline: 'nearest' }); }
    catch(e) { input.scrollIntoView(); }
}
window.shinunEnsureTypedAnswerVisible = shinunEnsureTypedAnswerVisible;
window._typeAnsPress = function() {
    var e = window.event || null;
    if (e && e.key === 'Enter') { e.preventDefault(); shinunSubmitTypedAnswer(); return false; }
    return true;
};
globalThis._typeAnsPress = window._typeAnsPress;

// ── Browser classes ──────────────────────────────────────────────────
function shinunAddBrowserClasses() {
    var ua = navigator.userAgent.toLowerCase();
    function add(c) { if (c) document.documentElement.classList.add(c); }
    if (/ipad/.test(ua)) add('ipad');
    else if (/iphone/.test(ua)) add('iphone');
    else if (/android/.test(ua)) add('android');
    if (/ipad|iphone|ipod/.test(ua)) add('ios');
    if (/ipad|iphone|ipod|android/.test(ua)) add('mobile');
    else if (/linux/.test(ua)) add('linux');
    else if (/windows/.test(ua)) add('win');
    else if (/mac/.test(ua)) add('mac');
    if (/firefox\//.test(ua)) add('firefox');
    else if (/chrome\//.test(ua)) add('chrome');
    else if (/safari\//.test(ua)) add('safari');
}
window.ankiPlatform = /iphone|ipad|ipod/.test(navigator.userAgent.toLowerCase()) ? 'ios' : 'other';
globalThis.ankiPlatform = window.ankiPlatform;

// ===== IO masks =====
function shinunParseIOBorder(value, fallback) {
    var parts = (value || fallback).trim().split(/\s+/);
    var width = parseFloat(parts.shift());
    return {
        width: Number.isFinite(width) ? width : 1,
        color: parts.join(' ') || '#212121'
    };
}
function shinunResolveIOStyle(canvas) {
    var style = getComputedStyle(canvas);
    var activeBorder = shinunParseIOBorder(style.getPropertyValue('--active-shape-border'), '1px #212121');
    var inactiveBorder = shinunParseIOBorder(style.getPropertyValue('--inactive-shape-border'), '1px #212121');
    var highlightBorder = shinunParseIOBorder(style.getPropertyValue('--highlight-shape-border'), '1px #ff8e8e');
    return {
        inactiveColor: style.getPropertyValue('--inactive-shape-color').trim() || '#ffeba2',
        activeColor: style.getPropertyValue('--active-shape-color').trim() || '#ff8e8e',
        highlightColor: style.getPropertyValue('--highlight-shape-color').trim() || '#ff8e8e00',
        inactiveBorderWidth: inactiveBorder.width,
        inactiveBorderColor: inactiveBorder.color,
        activeBorderWidth: activeBorder.width,
        activeBorderColor: activeBorder.color,
        highlightBorderWidth: highlightBorder.width,
        highlightBorderColor: highlightBorder.color
    };
}
window.shinunResolveIOStyle = shinunResolveIOStyle;

function shinunExtractIOShapes(selector) {
    return Array.from(document.querySelectorAll(selector)).map(function(el) {
        var pointsRaw = el.dataset.points;
        var points = null;
        if (pointsRaw) {
            var nums = pointsRaw.trim().split(/[\s,]+/).map(Number).filter(function(v) { return !Number.isNaN(v); });
            points = [];
            for (var i = 0; i + 1 < nums.length; i += 2) points.push({ x: nums[i], y: nums[i+1] });
        }
        return {
            type: el.dataset.shape,
            left: parseFloat(el.dataset.left||'0'), top: parseFloat(el.dataset.top||'0'),
            width: parseFloat(el.dataset.width||'0'), height: parseFloat(el.dataset.height||'0'),
            rx: parseFloat(el.dataset.rx||'0'), ry: parseFloat(el.dataset.ry||'0'),
            angle: parseFloat(el.dataset.angle||'0'),
            text: el.dataset.text||'',
            scale: parseFloat(el.dataset.scale||'1'),
            fontSize: parseFloat(el.dataset.fontSize||'0'),
            fill: el.dataset.fill||'#ffeba2',
            occludeInactive: (el.dataset.occludeInactive||el.dataset.occludeinactive||'')==='1',
            points: points
        };
    });
}
function shinunDrawIOShape(ctx, shape, size, fill, stroke, strokeWidth) {
    strokeWidth = Number.isFinite(strokeWidth) ? strokeWidth : 1;
    if (shape.type === 'text') {
        var fontSize = shape.fontSize > 0 ? shape.fontSize * size.height : 40;
        var scale = shape.scale > 0 ? shape.scale : 1;
        ctx.save(); ctx.font = fontSize + 'px Arial'; ctx.textBaseline = 'top'; ctx.scale(scale, scale);
        var lines = (shape.text || '').split('\n');
        var bm = ctx.measureText('M');
        var fh = bm.actualBoundingBoxAscent + bm.actualBoundingBoxDescent;
        var lh = 1.5 * fh; var maxW = 0;
        var sl = shape.left * size.width / scale, st = shape.top * size.height / scale;
        var angle = shape.angle * Math.PI / 180;
        lines.forEach(function(l) { var w = ctx.measureText(l).width; if (w > maxW) maxW = w; });
        if (angle) { ctx.translate(sl, st); ctx.rotate(angle); ctx.translate(-sl, -st); }
        ctx.fillStyle = '#ffffff';
        ctx.fillRect(sl, st, maxW + 5, lines.length * lh + 5);
        ctx.fillStyle = shape.fill || '#000000';
        lines.forEach(function(l, i) { ctx.fillText(l, sl, st + i * lh); });
        ctx.restore(); return;
    }
    if (shape.type === 'polygon' && shape.points && shape.points.length >= 2) {
        ctx.save(); ctx.beginPath();
        ctx.moveTo(shape.points[0].x * size.width, shape.points[0].y * size.height);
        for (var pi = 1; pi < shape.points.length; pi++)
            ctx.lineTo(shape.points[pi].x * size.width, shape.points[pi].y * size.height);
        ctx.closePath(); ctx.fillStyle = fill; ctx.fill();
        if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = strokeWidth; ctx.stroke(); }
        ctx.restore(); return;
    }
    var left = shape.left * size.width, top = shape.top * size.height;
    var angle = shape.angle * Math.PI / 180;
    ctx.save(); ctx.translate(left, top); ctx.rotate(angle);
    if (shape.type === 'rect') {
        var sw = shape.width * size.width, sh = shape.height * size.height;
        ctx.fillStyle = fill; ctx.fillRect(0, 0, sw, sh);
        if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = strokeWidth; ctx.strokeRect(0, 0, sw, sh); }
    } else if (shape.type === 'ellipse') {
        var rx = shape.rx * size.width, ry = shape.ry * size.height;
        ctx.beginPath(); ctx.ellipse(rx, ry, rx, ry, 0, 0, 2 * Math.PI);
        ctx.fillStyle = fill; ctx.fill();
        if (stroke) { ctx.strokeStyle = stroke; ctx.lineWidth = strokeWidth; ctx.stroke(); }
    }
    ctx.restore();
}
function shinunHitTestShape(shape, px, py, size) {
    if (shape.type === 'polygon' && shape.points && shape.points.length >= 3) {
        var inside = false;
        for (var i = 0, j = shape.points.length - 1; i < shape.points.length; j = i++) {
            var xi = shape.points[i].x * size.width, yi = shape.points[i].y * size.height;
            var xj = shape.points[j].x * size.width, yj = shape.points[j].y * size.height;
            if (((yi > py) !== (yj > py)) && (px < (xj - xi) * (py - yi) / (yj - yi) + xi)) inside = !inside;
        }
        return inside;
    }
    var angle = shape.angle * Math.PI / 180;
    var ox = shape.left * size.width, oy = shape.top * size.height;
    var dx = px - ox, dy = py - oy;
    var lx = dx * Math.cos(-angle) - dy * Math.sin(-angle);
    var ly = dx * Math.sin(-angle) + dy * Math.cos(-angle);
    if (shape.type === 'rect') {
        return lx >= 0 && lx <= shape.width * size.width && ly >= 0 && ly <= shape.height * size.height;
    } else if (shape.type === 'ellipse') {
        var rx = shape.rx * size.width, ry = shape.ry * size.height;
        var ex = lx - rx, ey = ly - ry;
        return (rx > 0 && ry > 0) ? ((ex*ex)/(rx*rx) + (ey*ey)/(ry*ry)) <= 1 : false;
    }
    return false;
}
var shinunIOOneTimeSetupDone = false;
function shinunSetupImageOcclusion() {
    var container = document.getElementById('image-occlusion-container');
    if (!container) return;
    var img = container.querySelector('img');
    if (!img) return;
    var canvas = document.getElementById('image-occlusion-canvas');
    if (!canvas) {
        canvas = document.createElement('canvas');
        canvas.id = 'image-occlusion-canvas';
        container.appendChild(canvas);
    }
    if (!shinunIOOneTimeSetupDone) {
        window.addEventListener('resize', function() { window.requestAnimationFrame(shinunSetupImageOcclusion); });
        shinunIOOneTimeSetupDone = true;
    }
    function waitForImg(cb) {
        if (!img || img.complete) { cb(); return; }
        var fn = function() { img.removeEventListener('load', fn); img.removeEventListener('error', fn); cb(); };
        img.addEventListener('load', fn); img.addEventListener('error', fn);
    }
    waitForImg(function() {
        window.requestAnimationFrame(function() {
            var canvasRef = document.getElementById('image-occlusion-canvas');
            if (!canvasRef) return;
            var dpr = window.devicePixelRatio || 1;
            var width = img.offsetWidth, height = img.offsetHeight;
            if (!width || !height) return;
            canvasRef.style.width = width + 'px'; canvasRef.style.height = height + 'px';
            canvasRef.width = width * dpr; canvasRef.height = height * dpr;
            function collectShapes() {
                var shapes = [];
                ['cloze-inactive','cloze','cloze-highlight'].forEach(function(cls) {
                    shinunExtractIOShapes('.' + cls + '[data-shape]').forEach(function(s) {
                        s._cls = cls; s._revealed = false; shapes.push(s);
                    });
                });
                container._shinunIOShapes = shapes;
            }
            function visibleShapes() {
                return (container._shinunIOShapes || []).filter(function(s) {
                    if (s._revealed) return false;
                    if (container._shinunMasksHidden) return false;
                    if (s._cls === 'cloze-inactive') return !!s.occludeInactive;
                    return true;
                });
            }
            function redraw() {
                var ctx = canvasRef.getContext('2d');
                if (!ctx) return;
                ctx.setTransform(1, 0, 0, 1, 0, 0);
                ctx.clearRect(0, 0, canvasRef.width, canvasRef.height);
                ctx.scale(dpr, dpr);
                var masksHidden = !!container._shinunMasksHidden;
                canvasRef.style.pointerEvents = shinunIsAnswerSide() && !masksHidden ? 'auto' : 'none';
                canvasRef.style.cursor = shinunIsAnswerSide() && !masksHidden ? 'pointer' : 'default';
                var style = shinunResolveIOStyle(canvasRef);
                var size = { width: width, height: height };
                visibleShapes().forEach(function(s) {
                    var fill;
                    var borderColor;
                    var borderWidth;
                    if (s._cls === 'cloze-inactive') {
                        fill = s.fill !== '#ffeba2' ? s.fill : style.inactiveColor;
                        borderColor = style.inactiveBorderColor;
                        borderWidth = style.inactiveBorderWidth;
                    } else if (s._cls === 'cloze') {
                        fill = style.activeColor;
                        borderColor = style.activeBorderColor;
                        borderWidth = style.activeBorderWidth;
                    } else {
                        fill = style.highlightColor;
                        borderColor = style.highlightBorderColor;
                        borderWidth = style.highlightBorderWidth;
                    }
                    shinunDrawIOShape(ctx, s, size, fill, borderColor, borderWidth);
                });
            }
            container._shinunRedrawIO = redraw;
            collectShapes();
            if (!canvasRef.dataset.shinunRevealBound) {
                canvasRef.addEventListener('click', function(event) {
                    if (!shinunIsAnswerSide() || container._shinunMasksHidden) return;
                    var rect = canvasRef.getBoundingClientRect();
                    var px = event.clientX - rect.left, py = event.clientY - rect.top;
                    var size = { width: img.offsetWidth, height: img.offsetHeight };
                    var shapes = container._shinunIOShapes || [];
                    for (var i = shapes.length - 1; i >= 0; i--) {
                        if (shinunHitTestShape(shapes[i], px, py, size)) {
                            shapes[i]._revealed = !shapes[i]._revealed;
                            redraw(); break;
                        }
                    }
                });
                canvasRef.dataset.shinunRevealBound = '1';
            }
            var toggleBtn = document.getElementById('toggle') || document.querySelector('.toggle');
            var hasInactiveMasks = !!document.querySelector('[data-occludeinactive="1"], [data-occludeInactive="1"]');
            container._shinunToggleMasks = function(event) {
                if (event) { event.preventDefault(); event.stopPropagation(); }
                container._shinunMasksHidden = !container._shinunMasksHidden;
                if (!container._shinunMasksHidden)
                    (container._shinunIOShapes || []).forEach(function(s) { s._revealed = false; });
                if (toggleBtn) toggleBtn.setAttribute('aria-pressed', container._shinunMasksHidden ? 'true' : 'false');
                redraw();
            };
            if (toggleBtn) {
                toggleBtn.type = 'button';
                toggleBtn.setAttribute('aria-pressed', container._shinunMasksHidden ? 'true' : 'false');
                if (!shinunIsAnswerSide() || !hasInactiveMasks) { toggleBtn.style.display = 'none'; }
                else {
                    toggleBtn.style.display = '';
                    if (!toggleBtn.dataset.shinunToggleBound) {
                        toggleBtn.addEventListener('click', function(e) { if (container._shinunToggleMasks) container._shinunToggleMasks(e); });
                        toggleBtn.dataset.shinunToggleBound = '1';
                    }
                }
            }
            redraw();
        });
    });
}
window.shinunSetupImageOcclusion = shinunSetupImageOcclusion;

// anki.imageOcclusion / anki.setupImageCloze compat shims
var anki = globalThis.anki || {};
globalThis.anki = anki; window.anki = anki;
anki.addBrowserClasses = shinunAddBrowserClasses;
anki.imageOcclusion = anki.imageOcclusion || {};
anki.imageOcclusion.setup = shinunSetupImageOcclusion;
anki.imageOcclusion.drawShape = shinunDrawIOShape;
anki.imageOcclusion.Shape = anki.imageOcclusion.Shape || function Shape() {};
anki.imageOcclusion.Text = anki.imageOcclusion.Text || function Text() {};
anki.imageOcclusion.Rectangle = anki.imageOcclusion.Rectangle || function Rectangle() {};
anki.imageOcclusion.Ellipse = anki.imageOcclusion.Ellipse || function Ellipse() {};
anki.imageOcclusion.Polygon = anki.imageOcclusion.Polygon || function Polygon() {};
anki.setupImageCloze = function() { shinunSetupImageOcclusion(); };
shinunAddBrowserClasses();

// ── Core QA update (mirrors upstream _updateQA) ──────────────────────
async function shinunUpdateQA(html, state, onupdate, onshown) {
    window.onUpdateHook = [];
    window.onShownHook = [];
    if (typeof onupdate === 'function') window.onUpdateHook.push(onupdate);
    if (typeof onshown === 'function') window.onShownHook.push(onshown);

    var qa = document.getElementById('qa');
    if (!qa) return;

    stopAllSystemAudio();
    var normalizedHTML = shinunNormalizeMathJaxMarkup(html || '');
    var needsMathJax = shinunContainsMathJaxMarkup(normalizedHTML);
    var preloadPromise = shinunPreloadResources(normalizedHTML);
    var mathJaxPromise = needsMathJax ? shinunEnsureMathJaxReady(1500) : Promise.resolve(null);

    try {
        await preloadPromise;
        // Keep the previous card visible while resources warm, and only
        // hide right before swapping the DOM to avoid blank-frame flashes.
        qa.style.transition = 'none';
        qa.style.opacity = '0';
        shinunApplyCardState(state || {});

        try { await shinunSetInnerHTML(qa, normalizedHTML); }
        catch(e) { qa.innerHTML = '<div>Error: ' + String(e).replace(/\n/g,'<br>') + '</div>'; }

        await shinunRunHooks(window.onUpdateHook);

        if (needsMathJax) {
            try {
                var mathJax = await mathJaxPromise;
                if (mathJax) {
                    if (typeof mathJax.typesetClear === 'function') {
                        mathJax.typesetClear();
                    }
                    await mathJax.typesetPromise([qa])
                        .catch(function(error) { console.error('MathJax failed', error); });
                }
            } catch (error) {
                console.error('MathJax unavailable', error);
            }
        }

        // Detect missing media
        document.querySelectorAll('img').forEach(function(img) {
            img.onerror = function() {
                var hint = document.createElement('span');
                hint.className = 'missing-media';
                hint.textContent = '⚠ ' + (img.getAttribute('src') || 'image');
                img.replaceWith(hint);
            };
            if (img.complete && img.naturalWidth === 0 && img.src) img.onerror();
        });
        document.querySelectorAll('.sound-btn').forEach(function(span) {
            var audio = span.querySelector('audio');
            if (!audio) return;
            audio.onerror = function() {
                var hint = document.createElement('span');
                hint.className = 'missing-media';
                hint.textContent = '⚠ ' + (audio.getAttribute('src') || 'audio');
                span.replaceWith(hint);
            };
        });

        var typeInput = document.getElementById('typeans');
        if (typeInput) {
            var ensureVisible = function() { window.setTimeout(shinunEnsureTypedAnswerVisible, 180); };
            typeInput.addEventListener('focus', ensureVisible);
            typeInput.addEventListener('click', ensureVisible);
            typeInput.addEventListener('input', ensureVisible);
            typeInput.focus(); ensureVisible();
        }

        shinunSetupImageOcclusion();
        await shinunRunHooks(window.onShownHook);
    } finally {
        // Avoid a forced fade-in on every flip/next-card update; it reads
        // as a content reload once MathJax and scripts are involved.
        qa.style.transition = 'none';
        qa.style.opacity = '1';
        shinunScheduleCardThemeReport();
    }
}

// ── Serial queue (mirrors upstream _queueAction) ─────────────────────
function shinunQueueAction(action) {
    window.__shinunUpdateQueue = (window.__shinunUpdateQueue || Promise.resolve()).then(action);
}

// ── Public API called from Swift via evaluateJavaScript ───────────────
function _showQuestion(html, prefetchHTML, bodyclass, autoplay, replayMode, alignTop, bodyPaddingBottom, cardPaddingBottom, lookupPopupEnabled, dictionaryScanLength) {
    shinunQueueAction(function() {
        return shinunUpdateQA(
            html,
            {
                isAnswerSide: false,
                lookupPopupEnabled: !!lookupPopupEnabled,
                dictionaryScanLength: dictionaryScanLength ?? 16,
                bodyClass: bodyclass,
                autoplayEnabled: !!autoplay,
                replayMode: replayMode || 'question',
                alignTop: !!alignTop,
                bodyPaddingBottom: bodyPaddingBottom || 16,
                cardPaddingBottom: cardPaddingBottom || 0,
                renderedAt: Date.now(),
                prefetchHTML: prefetchHTML || ''
            },
            function() {
                window.scrollTo(0, 0);
                // Reset for the new card so the answer side can use the
                // question-srcs exclusion path on the next flip.
                window.__shinunQuestionAudioSrcs = null;
            },
            function() {
                var typeans = document.getElementById('typeans');
                if (typeans) typeans.focus();
                var hasTemplateManagedMedia = shinunHasTemplateManagedMedia();
                if (shinunAutoplayEnabled() && !hasTemplateManagedMedia) shinunReplayAll(shinunReplayModeValue());
                // Record question-side audio srcs so `answerOnly` mode can
                // exclude them without relying on <hr id=answer> position.
                window.__shinunQuestionAudioSrcs = new Set(
                    shinunReplayItems().map(shinunReplayKey).filter(Boolean)
                );
                var ph = shinunPrefetchHTMLValue();
                if (shinunContainsMathJaxMarkup(html || '') || shinunContainsMathJaxMarkup(ph || '')) {
                    void shinunEnsureMathJaxReady(1500);
                }
                if (ph) shinunAllImagesLoaded().then(function() { return shinunPreloadResources(ph); });
            }
        );
    });
}

function _showAnswer(html, bodyclass, autoplay, replayMode, alignTop, bodyPaddingBottom, cardPaddingBottom, lookupPopupEnabled, dictionaryScanLength) {
    shinunQueueAction(function() {
        return shinunUpdateQA(
            html,
            {
                isAnswerSide: true,
                lookupPopupEnabled: !!lookupPopupEnabled,
                dictionaryScanLength: dictionaryScanLength ?? 16,
                bodyClass: bodyclass,
                autoplayEnabled: !!autoplay,
                replayMode: replayMode || 'answerOnly',
                alignTop: !!alignTop,
                bodyPaddingBottom: bodyPaddingBottom || 16,
                cardPaddingBottom: cardPaddingBottom || 0,
                renderedAt: Date.now(),
                prefetchHTML: ''
            },
            function() {
                // scroll to answer after images load
                shinunAllImagesLoaded().then(function() {
                    var marker = document.getElementById('answer');
                    if (marker) marker.scrollIntoView();
                });
            },
            function() {
                var hasTemplateManagedMedia = shinunHasTemplateManagedMedia();
                if (shinunAutoplayEnabled() && !hasTemplateManagedMedia) shinunReplayAll(shinunReplayModeValue());
            }
        );
    });
}

window._showQuestion = _showQuestion;
window._showAnswer = _showAnswer;
</script>
</head>
<body><div id="qa" class="card-frame"></div></body>
</html>
