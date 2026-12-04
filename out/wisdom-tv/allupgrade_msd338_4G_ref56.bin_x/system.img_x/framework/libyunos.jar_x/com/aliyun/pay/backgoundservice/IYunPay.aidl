package com.aliyun.pay.backgoundservice;
import com.aliyun.pay.backgoundservice.IYunPayCallback;
import android.os.Bundle;
interface IYunPay
{
	void registerCallback(in IYunPayCallback callback);
	void unregisterCallback(in IYunPayCallback callback);
	String Pay(String order,String sign,String path,in Bundle bundle);
	void getResult(String payResult,String payFeedback,in Bundle bundle);
}