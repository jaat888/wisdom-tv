package com.aliyun.pay.backgoundservice;
import android.os.Bundle;
interface IYunPayCallback {   
    void startActivity(String actionName,in Bundle bundle);  
    void getResult(String payResult,String payDetailInfomation,in Bundle bundle);
}   