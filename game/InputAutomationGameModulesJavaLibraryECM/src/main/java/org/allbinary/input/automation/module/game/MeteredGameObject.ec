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
// package org.allbinary.input.automation.module.game
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MeteredGameObjectInterface"
import "GraphicsAnalysisUtil"
import "BufferedImage"
import "StringMaker"
import "CommonSeps"

public class MeteredGameObject : JObject
{
public:
   Double * ratios;
   bool good;
   bool dropping;
   Integer minX;
   Integer maxX;
   Integer y;
   Integer size;
   JString RATIOS_LABEL;
   JString IS_GOOD_LABEL;
   JString IS_DROPPPING_LABEL;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MeteredGameObjectInterface") || JObject::jimplements(jname);
   }

   void jfields_MeteredGameObject()
   {
    this.good = false;
    this.dropping = false;
    this.RATIOS_LABEL = JR_lit("Ratios: ");
    this.IS_GOOD_LABEL = JR_lit("isGood: ");
    this.IS_DROPPPING_LABEL = JR_lit("isDropping: ");
   }
   MeteredGameObject jinit_MeteredGameObject_4(BufferedImage * bufferedImage, Integer minX, Integer maxX, Integer y)
   {
      Double jtemp1;
      Double jtemp2;
      Double jtemp3;
      jinit_JObject_0();
      jfields_MeteredGameObject();
      {
        this.setRatios((void *)(((Double *) JR_newArray(sizeof(Double), JR_len(bufferedImage)))));
        this.setMinX(minX);
        this.setMaxX(maxX);
        this.setY(y);
        this.setSize(maxX - minX);
        { int index; for (index = 0; index < JR_len(bufferedImage); index++) {
            double nominator;
            nominator = GraphicsAnalysisUtil_getNominator(bufferedImage[index], this.getMinX(), this.getMaxX(), this.getY());
            this.getRatios()[index] = (Double { }).jinit_Double_1(nominator / this.getSize());
        } }
        jtemp1 = this.getRatios()[JR_len(bufferedImage) - 1];
        if (jtemp1.doubleValue() > 0.93f) {
            this.setGood(true);
        } else {
            this.setGood(false);
        }
        jtemp2 = this.getRatios()[JR_len(bufferedImage) - 1];
        jtemp3 = this.getRatios()[0];
        if (jtemp2.doubleValue() < jtemp3.doubleValue()) {
            this.setDropping(true);
        } else {
            this.setDropping(false);
        }
      }
      return this;
   }
   virtual bool isGood()
   {
        return this.good;
   }
   virtual void setGood(bool good)
   {
        this.good = good;
   }
   virtual bool isDropping()
   {
        return this.dropping;
   }
   virtual void setDropping(bool dropping)
   {
        this.dropping = dropping;
   }
   virtual Double * getRatios()
   {
        return this.ratios;
   }
   virtual JString toString()
   {
      Double jtemp4;
        StringMaker stringBuffer;
        CommonSeps commonSeps;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        commonSeps = CommonSeps_getInstance();
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(this.RATIOS_LABEL);
        
        { int index; for (index = 0; index < JR_len(this.getRatios()); index++) {
            jtemp4 = this.getRatios()[index];
            stringBuffer.append(jtemp4.toString());
            
            if (index < JR_len(this.getRatios()) - 1) {
                stringBuffer.append(commonSeps.COMMA_SEP);
            }
        } }
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(this.IS_GOOD_LABEL);
        stringBuffer.appendboolean(this.isGood());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(this.IS_DROPPPING_LABEL);
        stringBuffer.appendboolean(this.isDropping());
        return stringBuffer.toString();
   }
   virtual void setRatios(Double * ratios)
   {
        this.ratios = ratios;
   }
   virtual Integer getMinX()
   {
        return this.minX;
   }
   virtual void setMinX(Integer minX)
   {
        this.minX = minX;
   }
   virtual Integer getMaxX()
   {
        return this.maxX;
   }
   virtual void setMaxX(Integer maxX)
   {
        this.maxX = maxX;
   }
   virtual Integer getY()
   {
        return this.y;
   }
   virtual void setY(Integer y)
   {
        this.y = y;
   }
   virtual Integer getSize()
   {
        return this.size;
   }
   virtual void setSize(Integer size)
   {
        this.size = size;
   }
};


void MeteredGameObject_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


