// Generated Code Do Not Modify
// package org.allbinary.android
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "View"
import "Context"
import "Toast"
import "CommonStrings"

public class ToastUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_ToastUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }

   ToastUtil jinit_ToastUtil_0()
   {
      jinit_JObject_0();
      jfields_ToastUtil();
      return this;
   }
   virtual void makeToast(View view, Context context, JString message, int time)
   {
        view.post((ToastUtil_MakeToast { }).jinit_ToastUtil_MakeToast_3(context, message, time));
   }
};

ToastUtil ToastUtil_instance;

void ToastUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ToastUtil_instance = (ToastUtil { }).jinit_ToastUtil_0();
}

ToastUtil ToastUtil_getInstance()
{
        return (ToastUtil_jclinit(), ToastUtil_instance);
}

//A member class instead of a local class using the method parameters since most of the converted languages do not have local classes.
public class ToastUtil_MakeToast : JObject
{
public:
   Context context;
   JString string;
   int time;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }
   ToastUtil_MakeToast jinit_ToastUtil_MakeToast_3(Context context, JString string, int time)
   {
      jinit_JObject_0();
      {
            this.context = context;
            this.string = string;
            this.time = time;
      }
      return this;
   }
   virtual void run()
   {
            LogUtil logUtil;
            logUtil = LogUtil_getInstance();
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                
                Toast_makeText(this.context, this.string, this.time).show();
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
   }
};


void ToastUtil_MakeToast_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


