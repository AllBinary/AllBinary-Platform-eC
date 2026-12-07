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
// package org.allbinary.graphics.opengles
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
import "TsUtil"
import "OpenGLFeatureFactory"
import "OpenGLFeature"
import "FileFactory"
import "FileStreamFactory"
import "StringUtil"
import "InputStream"
import "DataInputStream"
import "PreLogUtil"
import "NullCloseable"
import "Closeable"
import "StreamUtil"
import "OutputStream"
import "AbDataOutputStream"
import "Features"
import "ChangedGameFeatureListener"
import "MainFeatureFactory"
import "Feature"
import "StringMaker"

public class OpenGLConfiguration : JObject
{
public:
   LogUtil logUtil;
   JString FILE_;
   CommonStrings commonStrings;
   TsUtil tsUtil;
   bool opengl;
   OpenGLFeature type;
   OpenGLFeature imageColor;
   OpenGLFeature color;
   OpenGLFeature versionSelector;

   void jfields_OpenGLConfiguration()
   {
      OpenGLFeatureFactory jtemp3;
      OpenGLFeatureFactory jtemp4;
      OpenGLFeatureFactory jtemp5;
      OpenGLFeatureFactory jtemp6;
    this.logUtil = LogUtil_getInstance();
    this.FILE_ = JR_lit("OpenGLConfiguration.dat");
    this.commonStrings = CommonStrings_getInstance();
    this.tsUtil = TsUtil_getInstance();
    this.opengl = false;
    jtemp3 = OpenGLFeatureFactory_getInstance();
    this.type = jtemp3.OPENGL_AS_GAME_THREAD;
    jtemp4 = OpenGLFeatureFactory_getInstance();
    this.imageColor = jtemp4.IMAGE_COLOR_DEPTH_4444;
    jtemp5 = OpenGLFeatureFactory_getInstance();
    this.color = jtemp5.IMAGE_COLOR_DEPTH_4444;
    jtemp6 = OpenGLFeatureFactory_getInstance();
    this.versionSelector = jtemp6.OPENGL_AUTO_SELECT;
   }
   OpenGLConfiguration jinit_OpenGLConfiguration_0()
   {
      FileFactory jtemp7;
      jinit_JObject_0();
      jfields_OpenGLConfiguration();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp7 = FileFactory_getInstance();
            if (jtemp7.isFile(this.FILE_)) {
                this.read();
            } else {
                this.write();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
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
      StringUtil jtemp8;
        OpenGLFeatureFactory openGLFeatureFactory;
        FileStreamFactory fileInputStreamFactory;
        InputStream fileInputStream;
        DataInputStream dataInputStream;
        int openGLValue;
        JString version;
        JString type;
        JString imageColor;
        JString color;
        openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        fileInputStreamFactory = FileStreamFactory_getInstance();
        jtemp8 = StringUtil_getInstance();
        fileInputStream = fileInputStreamFactory.getFileInputStreamInstance(jtemp8.EMPTY_STRING, this.FILE_);
        dataInputStream = (DataInputStream { }).jinit_DataInputStream_1(fileInputStream);
        openGLValue = dataInputStream.readInt();
        if (openGLValue == 0) {
            this.setOpenGL(false);
        } else if (openGLValue == 1) {
            this.setOpenGL(true);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Invalid OpenGL Setting")));
        }
        version = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(version, openGLFeatureFactory.OPENGL_AUTO_SELECT.getName()) == 0) {
            this.setVersionSelector(openGLFeatureFactory.OPENGL_AUTO_SELECT);
        } else if (this.tsUtil.compareTo(version, openGLFeatureFactory.OPENGL_MINIMUM.getName()) == 0) {
            this.setVersionSelector(openGLFeatureFactory.OPENGL_MINIMUM);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("OpenGLConfiguration: Error reading version selector: ")), JR_ofString(version))));
        }
        type = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(type, openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName()) == 0) {
            this.setType(openGLFeatureFactory.OPENGL_AS_GAME_THREAD);
        } else if (this.tsUtil.compareTo(type, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName()) == 0) {
            this.setType(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("OpenGLConfiguration: Error reading image color")));
        }
        imageColor = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else if (this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else if (this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0) {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("OpenGLConfiguration: Error reading image color: ")), JR_ofString(imageColor))));
        }
        color = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444.getName()) == 0) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444);
        } else if (this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565.getName()) == 0) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565);
        } else if (this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888.getName()) == 0) {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("OpenGLConfiguration: Error reading color: ")), JR_ofString(color))));
        }
        PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Read Configuration: ")), JR_ofString(this.toString())), this, JR_lit("read"));
   }
   virtual void write()
   {
      StreamUtil jtemp9;
      StringUtil jtemp10;
      OpenGLFeature jtemp11;
      OpenGLFeature jtemp12;
      OpenGLFeature jtemp13;
      OpenGLFeature jtemp14;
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
            PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Write Configuration: ")), JR_ofString(this.toString())), this, JR_lit("write"));
            fileInputStreamFactory = FileStreamFactory_getInstance();
            jtemp10 = StringUtil_getInstance();
            fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(jtemp10.EMPTY_STRING, this.FILE_);
            dataOutputStream = (AbDataOutputStream { }).jinit_AbDataOutputStream_1(fileOutputStream);
            closeable = dataOutputStream;
            if (this.isOpenGL()) {
                dataOutputStream.writeInt(1);
            } else {
                dataOutputStream.writeInt(0);
            }
            jtemp11 = this.getVersionSelector();
            dataOutputStream.writeUTF(jtemp11.getName());
            jtemp12 = this.getType();
            dataOutputStream.writeUTF(jtemp12.getName());
            jtemp13 = this.getImageColor();
            dataOutputStream.writeUTF(jtemp13.getName());
            jtemp14 = this.getColor();
            dataOutputStream.writeUTF(jtemp14.getName());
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
            jtemp9 = StreamUtil_getInstance();
            jtemp9.close(closeable);
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void init()
   {
      ChangedGameFeatureListener jtemp15;
      MainFeatureFactory jtemp16;
      OpenGLFeatureFactory jtemp17;
      OpenGLFeatureFactory jtemp18;
      OpenGLFeatureFactory jtemp19;
        Features features;
        features = Features_getInstance();
        jtemp16 = MainFeatureFactory_getInstance();
        jtemp15 = ChangedGameFeatureListener_getInstance();
        if (jtemp15.isChangedFeature(jtemp16.STATIC)) {
            OpenGLFeatureFactory openGLFeatureFactory;
            openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
            if (this.isOpenGL()) {
                if (features.isFeature(openGLFeatureFactory.OPENGL_2D) || features.isFeature(openGLFeatureFactory.OPENGL_3D) || features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D)) {
                    jtemp18 = OpenGLFeatureFactory_getInstance();
                    if (!features.isDefault(jtemp18.OPENGL)) {
                        this.logUtil.putF(JR_lit("Turning on OpenGL as Default"), this, this.commonStrings.INIT);
                        jtemp19 = OpenGLFeatureFactory_getInstance();
                        features.addDefault(jtemp19.OPENGL);
                        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Using OpenGL Type Feature: ")), JR_ofObject(this.getType())), this, this.commonStrings.INIT);
                        features.addDefault(this.getType());
                        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Using OpenGL ImageColor Feature: ")), JR_ofObject(this.getImageColor())), this, this.commonStrings.INIT);
                        features.addDefault(this.getImageColor());
                        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Using OpenGL Color Feature: ")), JR_ofObject(this.getColor())), this, this.commonStrings.INIT);
                        features.addDefault(this.getColor());
                        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Using OpenGL Version Selector Feature: ")), JR_ofObject(this.getVersionSelector())), this, this.commonStrings.INIT);
                        features.addDefault(this.getVersionSelector());
                    }
                } else {
                    this.logUtil.putF(JR_lit("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)"), this, this.commonStrings.INIT);
                }
            } else {
                this.logUtil.putF(JR_lit("OpenGL is Off"), this, this.commonStrings.INIT);
            }
        } else {
            jtemp17 = OpenGLFeatureFactory_getInstance();
            if (this.isOpenGL() && !features.isDefault(jtemp17.OPENGL)) {
                PreLogUtil_put(JR_lit("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)"), this, this.commonStrings.INIT);
            }
        }
        PreLogUtil_put(this.toString(), this, this.commonStrings.INIT);
   }
   virtual void update(Feature gameFeature, bool colorLocked)
   {
        Features features;
        OpenGLFeatureFactory openGLFeatureFactory;
        bool modified;
        features = Features_getInstance();
        openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        modified = false;
        if (gameFeature == openGLFeatureFactory.OPENGL) {
            if (features.isFeature(gameFeature)) {
                if (!this.isOpenGL()) {
                    this.setOpenGL(true);
                    modified = true;
                }
            } else {
                if (this.isOpenGL()) {
                    this.setOpenGL(false);
                    modified = true;
                }
            }
        }
        if (gameFeature == openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS || gameFeature == openGLFeatureFactory.OPENGL_AS_GAME_THREAD) {
            if (features.isFeature(gameFeature)) {
                if (gameFeature != this.getType()) {
                    this.setType(((OpenGLFeature)(gameFeature)));
                    modified = true;
                }
            }
        }
        if (gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444 || gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_565 || gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888) {
            if (features.isFeature(gameFeature)) {
                if (this.getImageColor() != gameFeature) {
                    this.setImageColor(((OpenGLFeature)(gameFeature)));
                    if (colorLocked) {
                        if (gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444);
                        } else if (gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_565) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565);
                        } else if (gameFeature == openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888) {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888);
                        }
                    }
                    modified = true;
                }
            }
        }
        if (gameFeature == openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444 || gameFeature == openGLFeatureFactory.OPENGL_COLOR_DEPTH_565 || gameFeature == openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888) {
            if (features.isFeature(gameFeature)) {
                if (this.getColor() != gameFeature) {
                    this.setColor(((OpenGLFeature)(gameFeature)));
                    modified = true;
                }
            }
        }
        if (gameFeature == openGLFeatureFactory.OPENGL_AUTO_SELECT || gameFeature == openGLFeatureFactory.OPENGL_MINIMUM) {
            if (features.isFeature(gameFeature)) {
                this.setVersionSelector(((OpenGLFeature)(gameFeature)));
            }
            modified = true;
        }
        if (modified) {
            this.write();
        }
   }
   virtual void setOpenGL(bool opengl)
   {
        this.opengl = opengl;
   }
   virtual bool isOpenGL()
   {
        return this.opengl;
   }
   virtual void setImageColor(OpenGLFeature imageColor)
   {
        this.imageColor = imageColor;
   }
   virtual OpenGLFeature getImageColor()
   {
        return this.imageColor;
   }
   virtual void setColor(OpenGLFeature color)
   {
        this.color = color;
   }
   virtual OpenGLFeature getColor()
   {
        return this.color;
   }
   virtual void setVersionSelector(OpenGLFeature versionSelector)
   {
        this.versionSelector = versionSelector;
   }
   virtual OpenGLFeature getVersionSelector()
   {
        return this.versionSelector;
   }
   virtual void setType(OpenGLFeature type)
   {
        this.type = type;
   }
   virtual OpenGLFeature getType()
   {
        return this.type;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        StringUtil stringUtil;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringUtil = StringUtil_getInstance();
        stringBuffer.append(JR_lit(" isOpenGL: "));
        stringBuffer.appendboolean(this.isOpenGL());
        stringBuffer.append(JR_lit(" VersionSelector: "));
        stringBuffer.append(stringUtil.toString1(this.getVersionSelector()));
        stringBuffer.append(JR_lit(" Type: "));
        stringBuffer.append(stringUtil.toString1(this.getType()));
        stringBuffer.append(JR_lit(" Image Color: "));
        stringBuffer.append(stringUtil.toString1(this.getImageColor()));
        stringBuffer.append(JR_lit(" Color: "));
        stringBuffer.append(stringUtil.toString1(this.getColor()));
        return stringBuffer.toString();
   }
};

JObject OpenGLConfiguration_instance;

void OpenGLConfiguration_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   OpenGLConfiguration_instance = jtemp1.NULL_OBJECT;
}

OpenGLConfiguration OpenGLConfiguration_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((OpenGLConfiguration_jclinit(), OpenGLConfiguration_instance) == jtemp2.NULL_OBJECT) {
            OpenGLConfiguration_instance = (OpenGLConfiguration { }).jinit_OpenGLConfiguration_0();
        }
        return ((OpenGLConfiguration)((OpenGLConfiguration_jclinit(), OpenGLConfiguration_instance)));
}


