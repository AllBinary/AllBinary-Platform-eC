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
// package org.allbinary.game.configuration.feature
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StdUtil"
import "ABHashtable"
import "ChangedGameFeatureListener"

public class Feature : JObject
{
public:
   JString name;
   Feature jinit_Feature_1(JString name)
   {
      ChangedGameFeatureListener jtemp2;
      jinit_JObject_0();
      {
        this.name = name;
        Feature_add(name, this);
        jtemp2 = ChangedGameFeatureListener_getInstance();
        jtemp2.add(this);
      }
      return this;
   }
   virtual JString toString()
   {
        return this.getName();
   }
   virtual JString getName()
   {
        return this.name;
   }
};

ABHashtable Feature_hashtable;

void Feature_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   Feature_hashtable = jtemp1.createHashtable();
}

Feature Feature_getInstance1(JString name)
{
        return ((Feature)((Feature_jclinit(), Feature_hashtable).get_(name)));
}

void Feature_add(JString name, Feature gameFeature)
{
        (Feature_jclinit(), Feature_hashtable).put_2_ObjectObject(name, gameFeature);
}


