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
// package org.allbinary.gui.swing.workers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SwingWorker"
import "JList"
import "ListModel"

public class JListSwingWorker : SwingWorker
{
public:
   JList jList;
   ListModel listModel;
   JListSwingWorker jinit_JListSwingWorker_2(JList jList, ListModel listModel)
   {
      jinit_SwingWorker_0();
      {
        this.setJList(jList);
        this.setListModel(listModel);
      }
      return this;
   }
   virtual JObject doInBackground()
   {
        return null;
   }
   virtual void done()
   {
      JList jtemp1;
        jtemp1 = this.getJList();
        jtemp1.setModel(this.getListModel());
   }
   JList getJList()
   {
        return this.jList;
   }
   void setJList(JList jList)
   {
        this.jList = jList;
   }
   ListModel getListModel()
   {
        return this.listModel;
   }
   void setListModel(ListModel listModel)
   {
        this.listModel = listModel;
   }
};


void JListSwingWorker_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


