import reflex as rx

BRAND_ICONS = {"github", "instagram", "linkedin", "tiktok", "twitch", "youtube"}


def render_icon(tag: str, size: int, **props) -> rx.Component:
    if tag in BRAND_ICONS:
        return rx.image(
            src=rx.asset(f"icons/{tag}.svg"),
            alt="",
            width=f"{size}px",
            height=f"{size}px",
            **props,
        )
    return rx.icon(tag=tag, size=size, **props)
