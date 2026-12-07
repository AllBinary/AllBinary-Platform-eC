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
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellPositionBaseFactory"
import "LogUtil"
import "StdUtil"
import "ABHashtable"
import "CommonStrings"
import "AllBinaryTiledLayer"
import "StringMaker"
import "BasicGeographicMapCellPositionFactory"
import "BasicGeographicMap"

public class GeographicMapCellPositionFactory : GeographicMapCellPositionBaseFactory
{
public:
   LogUtil logUtil;

   void jfields_GeographicMapCellPositionFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }

   GeographicMapCellPositionFactory jinit_GeographicMapCellPositionFactory_0()
   {
      jinit_GeographicMapCellPositionBaseFactory_0();
      jfields_GeographicMapCellPositionFactory();
      return this;
   }
   virtual BasicGeographicMapCellPositionFactory getInstance1(BasicGeographicMap geographicMapInterface)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      Integer jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      Integer jtemp9;
        CommonStrings commonStrings;
        AllBinaryTiledLayer allBinaryTiledLayer;
        JObject geographicMapCellPositionFactoryCanBeNull;
        commonStrings = CommonStrings_getInstance();
        allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        geographicMapCellPositionFactoryCanBeNull = (GeographicMapCellPositionFactory_jclinit(), GeographicMapCellPositionFactory_hashtable).get_(allBinaryTiledLayer.getDataId());
        if (geographicMapCellPositionFactoryCanBeNull == null) {
            jtemp9 = allBinaryTiledLayer.getDataId();
            jtemp8 = (StringMaker { }).jinit_StringMaker_0();
            jtemp7 = jtemp8.append(JR_lit("Creating GeographicMapCellPositionFactory for TileLayer: "));
            jtemp6 = jtemp7.appendint(jtemp9.intValue());
            this.logUtil.putF(jtemp6.toString(), this, commonStrings.GET_INSTANCE);
            geographicMapCellPositionFactoryCanBeNull = (BasicGeographicMapCellPositionFactory { }).jinit_BasicGeographicMapCellPositionFactory_1(geographicMapInterface);
            (GeographicMapCellPositionFactory_jclinit(), GeographicMapCellPositionFactory_hashtable).put(allBinaryTiledLayer.getDataId(), geographicMapCellPositionFactoryCanBeNull);
            return ((BasicGeographicMapCellPositionFactory)(geographicMapCellPositionFactoryCanBeNull));
        } else {
            jtemp5 = allBinaryTiledLayer.getDataId();
            jtemp4 = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = jtemp4.append(JR_lit("Reusing GeographicMapCellPositionFactory for TileLayer: "));
            jtemp2 = jtemp3.appendint(jtemp5.intValue());
            this.logUtil.putF(jtemp2.toString(), this, commonStrings.GET_INSTANCE);
            return ((BasicGeographicMapCellPositionFactory)(geographicMapCellPositionFactoryCanBeNull));
        }
   }
};

ABHashtable GeographicMapCellPositionFactory_hashtable;

void GeographicMapCellPositionFactory_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   GeographicMapCellPositionFactory_hashtable = jtemp1.createHashtable();
}

ABHashtable GeographicMapCellPositionFactory_getHashtable()
{
        return (GeographicMapCellPositionFactory_jclinit(), GeographicMapCellPositionFactory_hashtable);
}


