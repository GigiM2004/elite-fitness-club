(function ($) {
    'use strict';

    function nextIndex(wrap) {
        var max = -1;
        wrap.find('.ef-repeater-rows .ef-repeater-row').each(function () {
            var n = parseInt($(this).attr('data-index'), 10);
            if (!isNaN(n) && n > max) { max = n; }
        });
        return max + 1;
    }

    function renumber(wrap) {
        var key = wrap.attr('data-key');
        wrap.find('.ef-repeater-rows .ef-repeater-row').each(function (position) {
            $(this).find('input, select').each(function () {
                var name = $(this).attr('name');
                if (name) {
                    $(this).attr('name', name.replace(new RegExp('ef_repeater\\[' + key + '\\]\\[\\d+\\]'), 'ef_repeater[' + key + '][' + position + ']'));
                }
            });
            $(this).attr('data-index', position);
        });
    }

    $(document).on('change', '#ef-select-all', function () {
        $('input[name="ef_record_ids[]"]').prop('checked', $(this).prop('checked'));
    });

    $(document).on('click', '.ef-repeater-add', function () {
        var wrap = $(this).closest('.ef-repeater');
        var tpl = wrap.find('.ef-repeater-template').html();
        var index = nextIndex(wrap);
        wrap.find('.ef-repeater-rows').append(tpl.replace(/__INDEX__/g, index));
        renumber(wrap);
    });

    $(document).on('click', '.ef-repeater-remove', function () {
        var wrap = $(this).closest('.ef-repeater');
        $(this).closest('.ef-repeater-row').remove();
        renumber(wrap);
    });

    $(document).on('click', '.ef-repeater-up', function () {
        var row = $(this).closest('.ef-repeater-row');
        var prev = row.prev('.ef-repeater-row');
        if (prev.length) { row.insertBefore(prev); renumber(row.closest('.ef-repeater')); }
    });

    $(document).on('click', '.ef-repeater-down', function () {
        var row = $(this).closest('.ef-repeater-row');
        var next = row.next('.ef-repeater-row');
        if (next.length) { row.insertAfter(next); renumber(row.closest('.ef-repeater')); }
    });

    $('.ef-repeater-rows').sortable({
        handle: '.ef-repeater-controls',
        axis: 'y',
        update: function () { renumber($(this).closest('.ef-repeater')); }
    });

    function syncGallery(field) {
        var ids = field.closest('.ef-meta-field').find('.ef-gallery-previews li').map(function () {
            return $(this).attr('data-id');
        }).get();
        field.val(ids.join(','));
    }

    $('.ef-gallery-previews').sortable({
        axis: 'y',
        update: function () { syncGallery($(this).closest('.ef-meta-field').find('.ef-gallery-input')); }
    });

    $(document).on('click', '.ef-gallery-remove', function () {
        var field = $(this).closest('.ef-meta-field').find('.ef-gallery-input');
        $(this).closest('li').remove();
        syncGallery(field);
    });

    $(document).on('click', '.ef-gallery-picker', function () {
        var button = $(this);
        var wrapper = button.closest('.ef-meta-field');
        var field = wrapper.find('.ef-gallery-input');
        if (!window.wp || !wp.media) { return; }

        var current = field.val() ? field.val().split(',').filter(Boolean) : [];
        var frame = wp.media({
            title: 'Galeri Fotoğrafları',
            button: { text: 'Seç' },
            multiple: true,
            library: { type: 'image' }
        });
        frame.on('open', function () {
            var selection = frame.state().get('selection');
            current.forEach(function (id) {
                var attachment = wp.media.attachment(id);
                if (attachment) {
                    attachment.fetch();
                    selection.add(attachment);
                }
            });
        });
        frame.on('select', function () {
            var list = wrapper.find('.ef-gallery-previews');
            var ids = [];
            list.empty();
            frame.state().get('selection').each(function (attachment) {
                var data = attachment.toJSON();
                ids.push(data.id);
                var thumb = (data.sizes && data.sizes.thumbnail) ? data.sizes.thumbnail.url : data.url;
                list.append('<li data-id="' + data.id + '"><img src="' + thumb + '" alt=""><button type="button" class="ef-gallery-remove" aria-label="Görseli kaldır">×</button></li>');
            });
            field.val(ids.join(','));
        });
        frame.open();
    });

    $(document).on('change', '.ef-gallery-files', function () {
        var input = this;
        var wrapper = $(this).closest('.ef-meta-field');
        var field = wrapper.find('.ef-gallery-input');
        var list = wrapper.find('.ef-gallery-previews');
        if (!input.files || !input.files.length || !window.efAdmin) { return; }

        var body = new FormData();
        body.append('action', 'ef_upload_gallery');
        body.append('nonce', efAdmin.nonce);
        body.append('post_id', $(this).attr('data-post'));
        Array.prototype.forEach.call(input.files, function (file) { body.append('files[]', file); });

        fetch(efAdmin.ajaxUrl, { method: 'POST', body: body })
            .then(function (r) { return r.json(); })
            .then(function (data) {
                if (!data.success || !data.data || !data.data.items) { return; }
                data.data.items.forEach(function (item) {
                    list.append('<li data-id="' + item.id + '"><img src="' + item.url + '" alt=""><button type="button" class="ef-gallery-remove" aria-label="Görseli kaldır">×</button></li>');
                });
                syncGallery(field);
                input.value = '';
            })
            .catch(function () {});
    });

    $(document).on('click', '.ef-media-picker', function () {
        var button = $(this);
        var field = button.closest('.ef-meta-field').find('input[type="hidden"]');
        if (!window.wp || !wp.media) { return; }
        var frame = wp.media({
            title: 'Görsel Seç',
            button: { text: 'Seç' },
            multiple: false
        });
        frame.on('select', function () {
            var attachment = frame.state().get('selection').first().toJSON();
            field.val(attachment.id);
            button.siblings('.ef-media-preview').html('<img src="' + attachment.url + '" alt="">');
        });
        frame.open();
    });
})(jQuery);
