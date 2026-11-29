// Generated Code Do Not Modify
// package org.allbinary.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "NullUtil"
import "CommonStrings"
import "MainFeatureFactory"
import "Features"
import "Feature"
import "StringMaker"

public class ApplicationConfiguration : JObject
{
public:
   LogUtil logUtil;
   bool fullscreen;
   bool showTitleBar;
   bool progressBarView;

   void jfields_ApplicationConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
    this.fullscreen = true;
    this.showTitleBar = false;
    this.progressBarView = false;
   }
   ApplicationConfiguration jinit_ApplicationConfiguration_0()
   {
      jinit_JObject_0();
      jfields_ApplicationConfiguration();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.read();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   void read()
   {
        this.setFullscreen(true);
        this.setProgressBarView(false);
        this.setShowTitleBar(false);
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Read Configuration: ")), JR_ofString(this.toString())), this, JR_lit("read"));
   }
   virtual void write()
   {
   }
   virtual void update(Feature gameFeature)
   {
      MainFeatureFactory jtemp3;
        jtemp3 = MainFeatureFactory_getInstance();
        if (gameFeature == jtemp3.FULL_SCREEN) {
            Features features;
            features = Features_getInstance();
            if (features.isFeature(gameFeature)) {
                if (!this.isFullscreen()) {
                    this.setFullscreen(true);
                    this.write();
                }
            } else {
                if (this.isFullscreen()) {
                    this.setFullscreen(false);
                    this.write();
                }
            }
        }
   }
   virtual void setFullscreen(bool fullscreen)
   {
        this.fullscreen = fullscreen;
   }
   virtual bool isFullscreen()
   {
        return this.fullscreen;
   }
   virtual void setShowTitleBar(bool showTitleBar)
   {
        this.showTitleBar = showTitleBar;
   }
   virtual bool isShowTitleBar()
   {
        return this.showTitleBar;
   }
   virtual void setProgressBarView(bool progressBarView)
   {
        this.progressBarView = progressBarView;
   }
   virtual bool isProgressBarView()
   {
        return this.progressBarView;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("isFullscreen: "));
        stringBuffer.appendboolean(this.isFullscreen());
        stringBuffer.append(JR_lit(" isProgressBarView: "));
        stringBuffer.appendboolean(this.isProgressBarView());
        stringBuffer.append(JR_lit(" isShowTitleBar: "));
        stringBuffer.appendboolean(this.isShowTitleBar());
        return stringBuffer.toString();
   }
};

JObject ApplicationConfiguration_instance;

void ApplicationConfiguration_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   ApplicationConfiguration_instance = jtemp1.NULL_OBJECT;
}

ApplicationConfiguration ApplicationConfiguration_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((ApplicationConfiguration_jclinit(), ApplicationConfiguration_instance) == jtemp2.NULL_OBJECT) {
            ApplicationConfiguration_instance = (ApplicationConfiguration { }).jinit_ApplicationConfiguration_0();
        }
        return ((ApplicationConfiguration)((ApplicationConfiguration_jclinit(), ApplicationConfiguration_instance)));
}


