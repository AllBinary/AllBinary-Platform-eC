// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryCustomScreen"
import "LogUtil"
import "CommonStrings"
import "ABCustomItem"
import "BasicColor"
import "Graphics"
import "StringUtil"

public class ABCustomForm : AllBinaryCustomScreen
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_ABCustomForm()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ABCustomForm jinit_ABCustomForm_4(JString title, ABCustomItem * items, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      jinit_AllBinaryCustomScreen_0();
      jfields_ABCustomForm();
      {
      }
      return this;
   }
   virtual ABCustomItem * getAllitems()
   {
        return ((ABCustomItem *) JR_newArray(sizeof(ABCustomItem), 0));
   }
   virtual int size()
   {
        return 0;
   }
   virtual void setSelectedIndex(int index)
   {
   }
   virtual int getSelectedIndex()
   {
        return 0;
   }
   virtual void deleteAll()
   {
   }
   virtual void delete_(int itemNum)
   {
   }
   virtual int append(ABCustomItem item)
   {
        return -1;
   }
   virtual void insert(int itemNum, ABCustomItem item)
   {
   }
   virtual void set_(int itemNum, ABCustomItem item)
   {
   }
   virtual ABCustomItem get_(int itemNum)
   {
        return ABCustomItem_getNullInstance();
   }
   virtual int getWidth()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual JString getTitle()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
};


void ABCustomForm_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


