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
// package org.allbinary.game.layer.capital
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Capital"
import "NumberStringHud"

public class HudCapital : Capital
{
public:
   NumberStringHud capitalGraphic;
   HudCapital jinit_HudCapital_1(NumberStringHud moneyGraphic)
   {
      jinit_Capital_0();
      {
        this.capitalGraphic = moneyGraphic;
      }
      return this;
   }
   virtual void removeMoney(int points)
   {
        Capital::removeMoney(points);
        this.capitalGraphic.reduce(points);
   }
   virtual int getTotalMoney()
   {
        return this.capitalGraphic.get_();
   }
   virtual void addMoney(int points)
   {
        Capital::addMoney(points);
        this.capitalGraphic.add(points);
   }
};


void HudCapital_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


