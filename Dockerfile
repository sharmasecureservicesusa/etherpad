FROM etherpad/etherpad:3.3.31

ARG ETHERPAD_PLUGINS="ep_align ep_headings2 ep_font_size ep_markdown ep_font_color ep_subscript_and_superscript ep_spellcheck ep_set_title_on_pad ep_code_formatting ep_comments_page ep_prompt_for_name ep_invite_via_email ep_font_family ep_search ep_announce ep_openid_connect ep_embedmedia ep_define ep_post_data ep_image_upload ep_hash_auth ep_table_of_contents ep_kodama ep_tables4 ep_headerauth ep_webhooks"

RUN if [ -n "${ETHERPAD_PLUGINS}" ]; then \
      pnpm run plugins i ${ETHERPAD_PLUGINS}; \
    fi
