/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer.geological.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicGameResources"
import "NullUtil"
import "AndroidUtil"
import "GameGraphicsResourceUtil"
import "GraphicsFeatureFactory"

public class GeologicalGameResources : BasicGameResources
{
public:
   GeologicalGameResources jinit_GeologicalGameResources_0()
   {
      jinit_BasicGameResources_0();
      {
        JString ROOT;
        JString SMALL;
        JString MEDIUM;
        JString SIZE_FOUR;
        JString SIZE_FIVE;
        JString SIZE_SIX;
        JString * SIZE;
        ROOT = JR_lit("/resource");
        SMALL = JR_lit("_20_by_20.png");
        MEDIUM = SMALL;
        SIZE_FOUR = SMALL;
        SIZE_FIVE = SMALL;
        SIZE_SIX = SMALL;
        SIZE = ((JString *) JR_arrayOfRef(5, SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX));
        BasicGameResources::init(ROOT, (void *)(SIZE));
      }
      return this;
   }
   virtual void append(JString ROOT, JString sizeString)
   {
        BasicGameResources::append(ROOT, sizeString);
   }
   virtual JString getString()
   {
      GameGraphicsResourceUtil jtemp3;
      GraphicsFeatureFactory jtemp4;
        if (AndroidUtil_isAndroid()) {
            jtemp4 = GraphicsFeatureFactory_getInstance();
            jtemp3 = GameGraphicsResourceUtil_getInstance();
            return jtemp3.getStringForFeature(jtemp4.SPRITE_QUARTER_ROTATION_GRAPHICS);
        } else {
            return BasicGameResources::getString();
        }
   }
};

JObject GeologicalGameResources_instance;

void GeologicalGameResources_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GeologicalGameResources_instance = jtemp1.NULL_OBJECT;
}

BasicGameResources GeologicalGameResources_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GeologicalGameResources_jclinit(), GeologicalGameResources_instance) == jtemp2.NULL_OBJECT) {
            GeologicalGameResources_instance = (GeologicalGameResources { }).jinit_GeologicalGameResources_0();
        }
        return ((GeologicalGameResources)((GeologicalGameResources_jclinit(), GeologicalGameResources_instance)));
}


