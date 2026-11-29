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
// package views.generic.inventory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

public class InventorySearchLoopInfo : JObject
{
public:
   int lastPage;
   int currentPage;
   int numberOfResultsOnCurrentPage;
   int numberOfResults;
   JString CURRENT;
   JString NUM;
   JString LAST;

   void jfields_InventorySearchLoopInfo()
   {
    this.lastPage = -1;
    this.currentPage = -1;
    this.numberOfResultsOnCurrentPage = 0;
    this.numberOfResults = 0;
    this.CURRENT = JR_lit("current: ");
    this.NUM = JR_lit(" num: ");
    this.LAST = JR_lit(" last: ");
   }

   InventorySearchLoopInfo jinit_InventorySearchLoopInfo_0()
   {
      jinit_JObject_0();
      jfields_InventorySearchLoopInfo();
      return this;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.CURRENT);
        stringBuffer.appendint(this.currentPage);
        stringBuffer.append(this.NUM);
        stringBuffer.appendint(this.numberOfResults);
        stringBuffer.append(this.LAST);
        stringBuffer.appendint(this.lastPage);
        return stringBuffer.toString();
   }
};


void InventorySearchLoopInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


