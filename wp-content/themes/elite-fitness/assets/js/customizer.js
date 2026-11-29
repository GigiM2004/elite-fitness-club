(function ($) {
    'use strict';

    function init() {
        $('.ef-sortable-list').each(function () {
            if ($(this).data('ef-sortable-ready')) { return; }
            $(this).data('ef-sortable-ready', true);
            $(this).sortable({
                handle: '.ef-sort-handle',
                axis: 'y',
                update: function () {
                    var order = $(this).find('li').map(function () {
                        return $(this).attr('data-slug');
                    }).get().join(',');
                    $(this).closest('.customize-control').find('input[type="hidden"]').val(order).trigger('change');
                }
            });
        });
    }

    $(document).ready(init);
    $(document).on('customize-controls-ready', init);
})(jQuery);
