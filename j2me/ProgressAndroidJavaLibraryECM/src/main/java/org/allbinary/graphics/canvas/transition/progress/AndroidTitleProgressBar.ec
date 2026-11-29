/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ProgressCanvas"
import "LogUtil"
import "CommonStrings"
import "NullProgressActivity"
import "ProgressActivityInterface"
import "BasicColor"
import "Graphics"

public class AndroidTitleProgressBar : ProgressCanvas
{
public:
   AndroidTitleProgressBar_ShowTitleProgressBarRunnable showTitleProgressBarRunnable;
   AndroidTitleProgressBar_DismissTitleProgressBarRunnable dismissTitleProgressBarRunnable;
   AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable progressDialogPortionSetProgressRunnable;
   AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable progressDialogSetProgressRunnable;
   JObject progressActivity;
   int portion;

   void jfields_AndroidTitleProgressBar()
   {
    this.showTitleProgressBarRunnable = (AndroidTitleProgressBar_ShowTitleProgressBarRunnable { }).jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_1(this);
    this.dismissTitleProgressBarRunnable = (AndroidTitleProgressBar_DismissTitleProgressBarRunnable { }).jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_1(this);
    this.progressDialogPortionSetProgressRunnable = (AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable { }).jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_1(this);
    this.progressDialogSetProgressRunnable = (AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable { }).jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_1(this);
    this.progressActivity = (NullProgressActivity_jclinit(), NullProgressActivity_NULL_PROGRESS_ACTIVITY);
    this.portion = 0;
   }
   AndroidTitleProgressBar jinit_AndroidTitleProgressBar_3(JString title, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ProgressCanvas_3(title, backgroundBasicColor, foregroundBasicColor);
        jfields_AndroidTitleProgressBar();
      }
      return this;
   }
   virtual void init(JObject activity)
   {
        this.progressActivity = activity;
   }
   virtual bool isInitialized()
   {
        if (this.progressActivity != (NullProgressActivity_jclinit(), NullProgressActivity_NULL_PROGRESS_ACTIVITY)) {
            return true;
        } else {
            return false;
        }
   }
   virtual void start()
   {
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
            ProgressCanvas::start();
            ((void (*)(void *, void *))JR_method(this.progressActivity, "runOnUiThread"))(this.progressActivity, this.showTitleProgressBarRunnable);
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual void end()
   {
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            ((void (*)(void *, void *))JR_method(this.progressActivity, "runOnUiThread"))(this.progressActivity, this.dismissTitleProgressBarRunnable);
            ProgressCanvas::end();
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME, e);
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual void addPortion(int value, JString text, int index)
   {
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            ProgressCanvas::addPortion(value, text, index);
            this.portion = value;
            ((void (*)(void *, void *))JR_method(this.progressActivity, "runOnUiThread"))(this.progressActivity, this.progressDialogPortionSetProgressRunnable);
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual void addNormalPortion(int value, JString text)
   {
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            ProgressCanvas::addNormalPortion(value, text);
            this.portion = value;
            ((void (*)(void *, void *))JR_method(this.progressActivity, "runOnUiThread"))(this.progressActivity, this.progressDialogPortionSetProgressRunnable);
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   virtual void setValue(int value)
   {
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            ProgressCanvas::setValue(value);
            ((void (*)(void *, void *))JR_method(this.progressActivity, "runOnUiThread"))(this.progressActivity, this.progressDialogSetProgressRunnable);
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setValue"), e);
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
   virtual void waitUntilDisplayed()
   {
   }
   virtual void paint(Graphics graphics)
   {
   }
};


void AndroidTitleProgressBar_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable : JObject
{
public:
   AndroidTitleProgressBar androidTitleProgressBar;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }
   AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_1(AndroidTitleProgressBar androidTitleProgressBar)
   {
      jinit_JObject_0();
      {
            this.androidTitleProgressBar = androidTitleProgressBar;
      }
      return this;
   }
   virtual void run()
   {
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                int value;
                value = ((int) this.androidTitleProgressBar.getValue());
                ((void (*)(void *, int))JR_method(this.androidTitleProgressBar.progressActivity, "onTitleProgressBarSetProgress"))(this.androidTitleProgressBar.progressActivity, value);
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
   }
};


void AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable : JObject
{
public:
   AndroidTitleProgressBar androidTitleProgressBar;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }
   AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_1(AndroidTitleProgressBar androidTitleProgressBar)
   {
      jinit_JObject_0();
      {
            this.androidTitleProgressBar = androidTitleProgressBar;
      }
      return this;
   }
   virtual void run()
   {
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                int value;
                value = ((int) (this.androidTitleProgressBar.getValue() + this.androidTitleProgressBar.getMaxValue() / this.androidTitleProgressBar.portion));
                ((void (*)(void *, int))JR_method(this.androidTitleProgressBar.progressActivity, "onTitleProgressBarSetProgress"))(this.androidTitleProgressBar.progressActivity, value);
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e = (Exception)jcaught2;
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
   }
};


void AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidTitleProgressBar_ShowTitleProgressBarRunnable : JObject
{
public:
   AndroidTitleProgressBar androidTitleProgressBar;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }
   AndroidTitleProgressBar_ShowTitleProgressBarRunnable jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_1(AndroidTitleProgressBar androidTitleProgressBar)
   {
      jinit_JObject_0();
      {
            this.androidTitleProgressBar = androidTitleProgressBar;
      }
      return this;
   }
   virtual void run()
   {
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            {
                JR_Frame jtry3;
                Throwable jrethrow3 = null;
                JR_push(&jtry3);
                if (setjmp(jtry3.buf) == 0) {
                int maxValue;
                maxValue = ((int) this.androidTitleProgressBar.getMaxValue());
                ((void (*)(void *, int, bool))JR_method(this.androidTitleProgressBar.progressActivity, "onShowTitleProgressBar"))(this.androidTitleProgressBar.progressActivity, maxValue, false);
                JR_pop(&jtry3);
                } else {
                Throwable jcaught3 = jtry3.exception;
                if (JR_isA(jcaught3, class(Exception))) {
                Exception e = (Exception)jcaught3;
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
                else jrethrow3 = jcaught3;
                }
                if (jrethrow3 != null) JR_throw(jrethrow3);
            }
   }
};


void AndroidTitleProgressBar_ShowTitleProgressBarRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class AndroidTitleProgressBar_DismissTitleProgressBarRunnable : JObject
{
public:
   AndroidTitleProgressBar androidTitleProgressBar;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }
   AndroidTitleProgressBar_DismissTitleProgressBarRunnable jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_1(AndroidTitleProgressBar androidTitleProgressBar)
   {
      jinit_JObject_0();
      {
            this.androidTitleProgressBar = androidTitleProgressBar;
      }
      return this;
   }
   virtual void run()
   {
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            {
                JR_Frame jtry4;
                Throwable jrethrow4 = null;
                JR_push(&jtry4);
                if (setjmp(jtry4.buf) == 0) {
                ((void (*)(void *))JR_method(this.androidTitleProgressBar.progressActivity, "onDismissTitleProgressBar"))(this.androidTitleProgressBar.progressActivity);
                JR_pop(&jtry4);
                } else {
                Throwable jcaught4 = jtry4.exception;
                if (JR_isA(jcaught4, class(Exception))) {
                Exception e = (Exception)jcaught4;
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
                else jrethrow4 = jcaught4;
                }
                if (jrethrow4 != null) JR_throw(jrethrow4);
            }
   }
};


void AndroidTitleProgressBar_DismissTitleProgressBarRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


