(function ($) {
    $.SimplePictureSlider = function (obj) {
        var name;     //这个是私有变量，外部无法访问
        var piclist = obj.find(".pic_lists").children("ul").children("li");
        var page_count = piclist.length;
		for(var i=0;i<page_count;i++){
			var pagedesc = piclist.eq(i).find(".step-item-header");
            var innerhtml = "<span class='current-order-in-step'>"+(i+1)+"</span>/"+page_count;
            pagedesc.html(innerhtml);
		}
        piclist.width(obj.width());
        var page = 1;
        piclist.find("a").focus(function(){
         //   obj.css("box-shadow", "0px 0px 25px #FFF");
        });
        piclist.find("a").blur(function(){
        //    obj.css("box-shadow","0px 0px 0px #FFF");
        });
        this.getDivObject = function(){
            return obj;
        };
        
        var myobj = this;
        this.doRight = function(){    //this.function方法，加上了this，就是公有方法了，外部可以访问。
            if (page_count > page) {
                page++;
                piclist.animate({
                    left: '-' + (page-1)*obj.width() + "px"
                },
                {
                    duration:1000,
                    complete:function(){
                        myobj.focus("right");
                    }
                });
            }
        };
        this.doLeft = function(){
            if (page > 1) {
                page--;
                piclist.animate({
                    left: "+=" + obj.width() + 'px'
                },
                {
                    duration:1000,
                    complete:function(){
                        myobj.focus("left");
                    }
                });
            }
        };
		this.doNext = function(){
			if (page_count > page) {
                page++;
                piclist.animate({
                    left: '-' + (page-1)*obj.width() + "px"
                },
                {
                    duration:1000,
                    complete:function(){
                        myobj.focus("right");
                    }
                });
            }else{
				page=1;
                piclist.animate({
                    left: "+=" + obj.width()*(page_count-1) + 'px'
                },
                {
                    duration:1000,
                    complete:function(){
                        myobj.focus("left");
                    }
                });
			}
        };
        this.getinner = function(index){
            return piclist.eq(index).find("a");
        };
        this.doUp = function(){return false;};
        this.doDown = function(){return false;};
        this.focus = function(direction){
            this.getinner(page-1).focus();
        };
    };
})(jQuery);