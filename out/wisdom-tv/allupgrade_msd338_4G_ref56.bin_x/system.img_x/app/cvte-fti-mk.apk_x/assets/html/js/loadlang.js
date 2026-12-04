

function loadProperties(){
	jQuery.i18n.properties({//加载资浏览器语言对应的资源文件
		name:'strings', //资源文件名称
		path:'i18n/', //资源文件路径
		mode:'map', //用Map的方式使用资源文件中的值
		callback: function() {//加载成功后设置显示内容
			$('#desc_volume').html($.i18n.prop('desc_volume'));
			$('#desc_menulist').html($.i18n.prop('desc_menulist'));
			$('#desc_menuitems').html($.i18n.prop('desc_menuitems'));
			$('#desc_entrance').html($.i18n.prop('desc_entrance'));
			$('#desc_multimode').html($.i18n.prop('desc_multimode'));
			$('#desc_tvinfo').html($.i18n.prop('desc_tvinfo'));
			$('#desc_channeledit').html($.i18n.prop('desc_channeledit'));
			$('#desc_channelsearch').html($.i18n.prop('desc_channelsearch'));
		}
	});
}