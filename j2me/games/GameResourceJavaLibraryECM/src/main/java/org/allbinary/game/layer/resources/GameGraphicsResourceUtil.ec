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
// package org.allbinary.game.layer.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "LogUtil"
import "StringUtil"
import "CommonStrings"
import "GraphicsFeatureFactory"
import "GraphicsFeature"
import "Features"
import "StringMaker"
import "OpenGLFeatureUtil"
import "CanvasStrings"

public class GameGraphicsResourceUtil : JObject
{
public:
   LogUtil logUtil;
   JString SPRITE;
   JString QUARTER;
   JString name;

   void jfields_GameGraphicsResourceUtil()
   {
      StringUtil jtemp3;
    this.logUtil = LogUtil_getInstance();
    this.SPRITE = JR_lit("_sprite");
    this.QUARTER = JR_lit("_quarter");
    jtemp3 = StringUtil_getInstance();
    this.name = jtemp3.EMPTY_STRING;
   }
   GameGraphicsResourceUtil jinit_GameGraphicsResourceUtil_0()
   {
      jinit_JObject_0();
      jfields_GameGraphicsResourceUtil();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.name = this.getString();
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
   JString getString()
   {
        GraphicsFeatureFactory graphicsFeatureFactory;
        GraphicsFeature graphicsFeature;
        Features features;
        graphicsFeatureFactory = GraphicsFeatureFactory_getInstance();
        graphicsFeature = graphicsFeatureFactory.NONE;
        features = Features_getInstance();
        if (features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) {
            graphicsFeature = graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS;
        } else if (features.isFeature(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)) {
            graphicsFeature = graphicsFeatureFactory.SPRITE_FULL_GRAPHICS;
        } else if (features.isFeature(graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)) {
            graphicsFeature = graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS;
        } else if (features.isFeature(graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)) {
            graphicsFeature = graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY;
        }
        return this.getStringForFeature(graphicsFeature);
   }
   virtual JString getStringForFeature(GraphicsFeature graphicsFeature)
   {
      OpenGLFeatureUtil jtemp4;
      CanvasStrings jtemp5;
        StringMaker stringBuffer;
        GraphicsFeatureFactory graphicsFeatureFactory;
        Features features;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        graphicsFeatureFactory = GraphicsFeatureFactory_getInstance();
        stringBuffer.delete_(0, stringBuffer.length());
        features = Features_getInstance();
        if (features.isFeature(graphicsFeatureFactory.VECTOR_GRAPHICS)) {
        } else if (features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS)) {
            if (graphicsFeature == graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS || graphicsFeature == graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY) {
            } else if (graphicsFeature == graphicsFeatureFactory.SPRITE_FULL_GRAPHICS) {
                stringBuffer.append(this.SPRITE);
            } else if (graphicsFeature == graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS) {
                stringBuffer.append(this.QUARTER);
                stringBuffer.append(this.SPRITE);
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("None/Unknown Sub Image Resource Type Specified")));
            }
        } else if (jtemp4.isAnyThreed()) {
            jtemp5 = CanvasStrings_getInstance();
            stringBuffer.append(jtemp5.OBJ_MODEL);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("None/Unknown Main Image Resource Type Specified")));
        }
        return stringBuffer.toString();
   }
   virtual JString getName()
   {
        return this.name;
   }
};

JObject GameGraphicsResourceUtil_instance;

void GameGraphicsResourceUtil_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GameGraphicsResourceUtil_instance = jtemp1.NULL_OBJECT;
}

GameGraphicsResourceUtil GameGraphicsResourceUtil_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GameGraphicsResourceUtil_jclinit(), GameGraphicsResourceUtil_instance) == jtemp2.NULL_OBJECT) {
            GameGraphicsResourceUtil_instance = (GameGraphicsResourceUtil { }).jinit_GameGraphicsResourceUtil_0();
        }
        return ((GameGraphicsResourceUtil)((GameGraphicsResourceUtil_jclinit(), GameGraphicsResourceUtil_instance)));
}


