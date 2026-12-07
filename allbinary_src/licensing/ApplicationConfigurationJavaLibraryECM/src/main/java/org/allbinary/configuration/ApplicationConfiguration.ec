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
import "FileFactory"
import "CommonStrings"
import "FileStreamFactory"
import "StringUtil"
import "InputStream"
import "AbDataInputStream"
import "NullCloseable"
import "Closeable"
import "StreamUtil"
import "OutputStream"
import "AbDataOutputStream"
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
   JString FILE_;

   void jfields_ApplicationConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
    this.fullscreen = true;
    this.showTitleBar = false;
    this.progressBarView = false;
    this.FILE_ = JR_lit("ReloadConfiguration.dat");
   }
   ApplicationConfiguration jinit_ApplicationConfiguration_0()
   {
      FileFactory jtemp3;
      jinit_JObject_0();
      jfields_ApplicationConfiguration();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp3 = FileFactory_getInstance();
            if (jtemp3.isFile(this.FILE_)) {
                this.read();
            } else {
                this.write();
            }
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
      StringUtil jtemp4;
        FileStreamFactory fileInputStreamFactory;
        InputStream fileInputStream;
        AbDataInputStream dataInputStream;
        int fullScreen;
        int progressBarView;
        int showTitleBar;
        fileInputStreamFactory = FileStreamFactory_getInstance();
        jtemp4 = StringUtil_getInstance();
        fileInputStream = fileInputStreamFactory.getFileInputStreamInstance(jtemp4.EMPTY_STRING, this.FILE_);
        dataInputStream = (AbDataInputStream { }).jinit_AbDataInputStream_1(fileInputStream);
        fullScreen = dataInputStream.readInt();
        if (fullScreen == 0) {
            this.setFullscreen(false);
        } else if (fullScreen == 1) {
            this.setFullscreen(true);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Invalid FullScreen ActivityConfiguration")));
        }
        progressBarView = dataInputStream.readInt();
        if (progressBarView == 0) {
            this.setProgressBarView(false);
        } else if (progressBarView == 1) {
            this.setProgressBarView(true);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Invalid ProgressBarView ActivityConfiguration")));
        }
        showTitleBar = dataInputStream.readInt();
        if (showTitleBar == 0) {
            this.setShowTitleBar(false);
        } else if (showTitleBar == 1) {
            this.setShowTitleBar(true);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Invalid ShowTitleBar ActivityConfiguration")));
        }
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Read Configuration: ")), JR_ofString(this.toString())), this, JR_lit("read"));
   }
   virtual void write()
   {
      StreamUtil jtemp5;
      StringUtil jtemp6;
        JObject closeable;
        closeable = (NullCloseable_jclinit(), NullCloseable_NULL_CLOSEABLE);
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            FileStreamFactory fileInputStreamFactory;
            OutputStream fileOutputStream;
            AbDataOutputStream dataOutputStream;
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Write Configuration: ")), JR_ofString(this.toString())), this, JR_lit("write"));
            fileInputStreamFactory = FileStreamFactory_getInstance();
            jtemp6 = StringUtil_getInstance();
            fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(jtemp6.EMPTY_STRING, this.FILE_);
            dataOutputStream = (AbDataOutputStream { }).jinit_AbDataOutputStream_1(fileOutputStream);
            closeable = dataOutputStream;
            if (this.isFullscreen()) {
                dataOutputStream.writeInt(1);
            } else {
                dataOutputStream.writeInt(0);
            }
            if (this.isProgressBarView()) {
                dataOutputStream.writeInt(1);
            } else {
                dataOutputStream.writeInt(0);
            }
            if (this.isShowTitleBar()) {
                dataOutputStream.writeInt(1);
            } else {
                dataOutputStream.writeInt(0);
            }
            dataOutputStream.flush();
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            jtemp5 = StreamUtil_getInstance();
            jtemp5.close(closeable);
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void update(Feature gameFeature)
   {
      MainFeatureFactory jtemp7;
        jtemp7 = MainFeatureFactory_getInstance();
        if (gameFeature == jtemp7.FULL_SCREEN) {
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


