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
import "EnumerationUtil"
import "SmallIntegerSingletonFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "Enumeration"
import "ABHashtable"
import "Layer"

public class LevelLayersFinder : JObject
{
public:
   EnumerationUtil enumerationUtil;

   void jfields_LevelLayersFinder()
   {
    this.enumerationUtil = EnumerationUtil_getInstance();
   }

   LevelLayersFinder jinit_LevelLayersFinder_0()
   {
      jinit_JObject_0();
      jfields_LevelLayersFinder();
      return this;
   }
   virtual BasicArrayList get_(ABHashtable hashtable)
   {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        BasicArrayList list;
        JObject enumeration;
        ABHashtable layerHashtableCanBeNull;
        Integer integerCanBeNull;
        Integer cachedIntegerCanBeNull;
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        enumeration = hashtable.keys();
        layerHashtableCanBeNull = null;
        integerCanBeNull = null;
        cachedIntegerCanBeNull = null;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            layerHashtableCanBeNull = ((ABHashtable)(hashtable.get_(((JObject)(this.enumerationUtil.nextElement(enumeration))))));
            integerCanBeNull = ((Integer)(layerHashtableCanBeNull.get_(((JObject)((Layer_jclinit(), Layer_ID))))));
            cachedIntegerCanBeNull = smallIntegerSingletonFactory.getAt(integerCanBeNull.intValue());
            if (!list.contains(cachedIntegerCanBeNull)) {
                list.add(cachedIntegerCanBeNull);
            }
        }
        return list;
   }
};

LevelLayersFinder LevelLayersFinder_instance;

void LevelLayersFinder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LevelLayersFinder_instance = (LevelLayersFinder { }).jinit_LevelLayersFinder_0();
}

LevelLayersFinder LevelLayersFinder_getInstance()
{
        return (LevelLayersFinder_jclinit(), LevelLayersFinder_instance);
}


