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
import "MeteredGameObject"
import "HitPointGameObjectInterface"
import "BufferedImage"
import "CommonSeps"
import "StringMaker"

public class HitPointGameObject : MeteredGameObject
{
public:
   bool damaged;
   bool closeDeath;
   JString HP_LABEL;
   JString IS_DAMAGED_LABEL;
   JString IS_CLOSE_DEATH_LABEL;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HitPointGameObjectInterface") || !strcmp(jname, "MeteredGameObjectInterface") || MeteredGameObject::jimplements(jname);
   }

   void jfields_HitPointGameObject()
   {
    this.damaged = false;
    this.closeDeath = false;
    this.HP_LABEL = JR_lit("HP: ");
    this.IS_DAMAGED_LABEL = JR_lit("isDamaged: ");
    this.IS_CLOSE_DEATH_LABEL = JR_lit("isCloseDeath: ");
   }
   HitPointGameObject jinit_HitPointGameObject_4(BufferedImage * bufferedImage, Integer minX, Integer maxX, Integer y)
   {
      Double jtemp1;
      Double jtemp2;
      {
        jinit_MeteredGameObject_4((void *)(bufferedImage), minX, maxX, y);
        jfields_HitPointGameObject();
        jtemp1 = this.getRatios()[JR_len(bufferedImage) - 1];
        if (jtemp1.doubleValue() < 1.0f) {
            this.setDamaged(true);
        } else {
            this.setDamaged(false);
        }
        jtemp2 = this.getRatios()[JR_len(bufferedImage) - 1];
        if (jtemp2.doubleValue() > 0.25f) {
            this.closeDeath = false;
        } else {
            this.closeDeath = true;
        }
      }
      return this;
   }
   virtual bool isMoreThan(float aFloat)
   {
      Double jtemp3;
        
        jtemp3 = this.getRatios()[JR_len(this.getRatios()) - 1];
        if (jtemp3.doubleValue() > aFloat) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isCloseDeath()
   {
        return this.closeDeath;
   }
   virtual void setCloseDeath(bool closeDeath)
   {
        this.closeDeath = closeDeath;
   }
   virtual bool isDamaged()
   {
        return this.damaged;
   }
   virtual void setDamaged(bool damaged)
   {
        this.damaged = damaged;
   }
   virtual JString toString()
   {
        CommonSeps commonSeps;
        StringMaker stringBuffer;
        commonSeps = CommonSeps_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.HP_LABEL);
        stringBuffer.append(MeteredGameObject::toString());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(this.IS_DAMAGED_LABEL);
        stringBuffer.appendboolean(this.isDamaged());
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(this.IS_CLOSE_DEATH_LABEL);
        stringBuffer.appendboolean(this.isCloseDeath());
        return stringBuffer.toString();
   }
};


void HitPointGameObject_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


