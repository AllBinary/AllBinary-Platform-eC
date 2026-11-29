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
import "OpenGLFeatureFactory"
import "OpenGLFeature"
import "Features"
import "ChangedGameFeatureListener"
import "MainFeatureFactory"
import "PreLogUtil"
import "Feature"
import "StringMaker"
import "StringUtil"

public class OpenGLConfiguration : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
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
    this.commonStrings = CommonStrings_getInstance();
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
      jinit_JObject_0();
      jfields_OpenGLConfiguration();
      {
      }
      return this;
   }
   virtual void write()
   {
   }
   virtual void init()
   {
      ChangedGameFeatureListener jtemp7;
      MainFeatureFactory jtemp8;
      OpenGLFeatureFactory jtemp9;
      OpenGLFeatureFactory jtemp10;
      OpenGLFeatureFactory jtemp11;
        Features features;
        features = Features_getInstance();
        jtemp8 = MainFeatureFactory_getInstance();
        jtemp7 = ChangedGameFeatureListener_getInstance();
        if (jtemp7.isChangedFeature(jtemp8.STATIC)) {
            if (this.isOpenGL()) {
                jtemp10 = OpenGLFeatureFactory_getInstance();
                if (!features.isDefault(jtemp10.OPENGL)) {
                    this.logUtil.putF(JR_lit("Turning on OpenGL"), this, this.commonStrings.INIT);
                    jtemp11 = OpenGLFeatureFactory_getInstance();
                    features.addDefault(jtemp11.OPENGL);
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
                this.logUtil.putF(JR_lit("OpenGL is Off"), this, this.commonStrings.INIT);
            }
        } else {
            jtemp9 = OpenGLFeatureFactory_getInstance();
            if (this.isOpenGL() && !features.isDefault(jtemp9.OPENGL)) {
                PreLogUtil_put(JR_lit("OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)"), this, this.commonStrings.INIT);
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


