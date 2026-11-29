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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryGameLayer"
import "CollidableInterfaceCompositeInterface"
import "NullUtil"
import "StringUtil"
import "RectangleFactory"
import "ViewPositionBase"
import "CollidableNeverCollideBehaviorFactory"
import "CollidableBaseBehavior"
import "Rectangle"
import "CollidableBaseBehaviorFactory"
import "ForcedLogUtil"
import "ArtificialIntelligence"
import "ArtificialIntelligenceInterface"
import "CommonSeps"
import "StringMaker"

public class CollidableCompositeLayer : AllBinaryGameLayer
{
public:
   CollidableBaseBehavior collidableInferface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CollidableInterfaceCompositeInterface") || AllBinaryGameLayer::jimplements(jname);
   }

   void jfields_CollidableCompositeLayer()
   {
      CollidableNeverCollideBehaviorFactory jtemp4;
    jtemp4 = CollidableNeverCollideBehaviorFactory_getInstance();
    this.collidableInferface = jtemp4.createBehavior();
   }
   CollidableCompositeLayer jinit_CollidableCompositeLayer_4(JString name, Rectangle layerInfo, ViewPositionBase viewPosition, CollidableBaseBehaviorFactory collidableBaseBehaviorFactory)
   {
      {
        jinit_AllBinaryGameLayer_3(name, layerInfo, viewPosition);
        jfields_CollidableCompositeLayer();
        if (collidableBaseBehaviorFactory != CollidableNeverCollideBehaviorFactory_getInstance()) {
            this.setCollidableInferface(collidableBaseBehaviorFactory.createBehavior());
        }
      }
      return this;
   }
   virtual JObject getArtificialIntelligenceInterface()
   {
        ForcedLogUtil_log(this.commonStrings.NOT_IMPLEMENTED, this);
        return ArtificialIntelligence_getInstance();
   }
   virtual CollidableBaseBehavior getCollidableInferface()
   {
        return this.collidableInferface;
   }
   virtual void setCollidableInferface(CollidableBaseBehavior collidableInferface)
   {
        this.collidableInferface = collidableInferface;
   }
   virtual bool implmentsCollidableInterface()
   {
        return true;
   }
   virtual void toStringAppend(StringMaker stringBuffer)
   {
      CollidableBaseBehavior jtemp5;
        CommonSeps commonSeps;
        commonSeps = CommonSeps_getInstance();
        AllBinaryGameLayer::toStringAppend(stringBuffer);
        stringBuffer.append(commonSeps.NEW_LINE);
        jtemp5 = this.getCollidableInferface();
        stringBuffer.append(jtemp5.toString());
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        this.toStringAppend(stringBuffer);
        return stringBuffer.toString();
   }
};

JObject CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYER;

void CollidableCompositeLayer_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYER = jtemp1.NULL_OBJECT;
}

CollidableCompositeLayer CollidableCompositeLayer_getNullInstance()
{
      NullUtil jtemp2;
      StringUtil jtemp3;
        jtemp2 = NullUtil_getInstance();
        if ((CollidableCompositeLayer_jclinit(), CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYER) == jtemp2.NULL_OBJECT) {
            jtemp3 = StringUtil_getInstance();
            CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYER = (CollidableCompositeLayer { }).jinit_CollidableCompositeLayer_4(jtemp3.EMPTY_STRING, (RectangleFactory_jclinit(), RectangleFactory_SINGLETON), (ViewPositionBase_jclinit(), ViewPositionBase_NULL_VIEW_POSITION), CollidableNeverCollideBehaviorFactory_getInstance());
        }
        return ((CollidableCompositeLayer)((CollidableCompositeLayer_jclinit(), CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYER)));
}


