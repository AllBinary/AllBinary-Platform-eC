/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.image.gui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "ImageProcessedVisitor"
import "LogUtil"
import "CommonStrings"
import "CommonSeps"
import "ImageStrings"
import "ImageProcessorInput"
import "BufferedImage"
import "CanvasTrimUtil"
import "CanvasExpandUtil"
import "JCheckBox"
import "Graphics"
import "JButton"
import "JLabel"
import "JTextField"
import "ActionListener"
import "ActionEvent"
import "GroupLayout"
import "CommonPhoneStrings"
import "LayoutStyle"
import "File"
import "StringMaker"
import "ImageIO"
import "RenderedImage"
import "StringUtil"
import "IOException"

public class CanvasImageJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CommonSeps commonSeps;
   ImageStrings imageStrings;
   ImageProcessorInput imageProcessorInput;
   BufferedImage result;
   JButton generateJButton;
   JTextField heightReductionTextField;
   JTextField heightReductionTextField1;
   JLabel jLabel4;
   JLabel jLabel5;
   JLabel jLabel6;
   JLabel jLabel7;
   JLabel jLabel8;
   JPanel jPanel1;
   JPanel jPanel2;
   JTextField widthReductionTextField;
   JTextField widthReductionTextField1;
   JCheckBox writeOverOriginalJCheckBox;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageProcessedVisitor") || !strcmp(jname, "ImageProcessorInputCompositeInterface") || JPanel::jimplements(jname);
   }

   void jfields_CanvasImageJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.imageStrings = ImageStrings_getInstance();
   }
   CanvasImageJPanel jinit_CanvasImageJPanel_1(ImageProcessorInput imageProcessorInput)
   {
      {
        jinit_JPanel_0();
        jfields_CanvasImageJPanel();
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
      }
      return this;
   }
   virtual void process()
   {
      Thread jtemp1;
        jtemp1 = null /* Java anonymous class of Thread: not converted */;
        jtemp1.start();
   }
   void initComponents()
   {
      CommonPhoneStrings jtemp4;
      CommonPhoneStrings jtemp5;
      CommonPhoneStrings jtemp6;
      CommonPhoneStrings jtemp7;
        GroupLayout jPanel1Layout;
        GroupLayout jPanel2Layout;
        GroupLayout layout;
        this.writeOverOriginalJCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.jPanel1 = null /* Java anonymous class of JPanel: not converted */;
        this.generateJButton = (JButton { }).jinit_JButton_0();
        this.jLabel4 = (JLabel { }).jinit_JLabel_0();
        this.jPanel2 = (JPanel { }).jinit_JPanel_0();
        this.jLabel5 = (JLabel { }).jinit_JLabel_0();
        this.widthReductionTextField = (JTextField { }).jinit_JTextField_0();
        this.jLabel6 = (JLabel { }).jinit_JLabel_0();
        this.heightReductionTextField = (JTextField { }).jinit_JTextField_0();
        this.widthReductionTextField1 = (JTextField { }).jinit_JTextField_0();
        this.jLabel7 = (JLabel { }).jinit_JLabel_0();
        this.jLabel8 = (JLabel { }).jinit_JLabel_0();
        this.heightReductionTextField1 = (JTextField { }).jinit_JTextField_0();
        this.writeOverOriginalJCheckBox.setSelected(true);
        this.writeOverOriginalJCheckBox.setText(JR_lit("Write Over Original"));
        this.writeOverOriginalJCheckBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        jPanel1Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 0, (Short_jclinit(), Short_MAX_VALUE)));
        
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 196, (Short_jclinit(), Short_MAX_VALUE)));
        this.generateJButton.setText(JR_lit("Generate"));
        this.generateJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel4.setText(JR_lit("Results:"));
        this.jLabel5.setText(JR_lit("Right:"));
        jtemp4 = CommonPhoneStrings_getInstance();
        this.widthReductionTextField.setText(jtemp4.ZERO);
        this.widthReductionTextField.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel6.setText(JR_lit("Bottom"));
        jtemp5 = CommonPhoneStrings_getInstance();
        this.heightReductionTextField.setText(jtemp5.ZERO);
        jtemp6 = CommonPhoneStrings_getInstance();
        this.widthReductionTextField1.setText(jtemp6.ZERO);
        this.widthReductionTextField1.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel7.setText(JR_lit("Top"));
        this.jLabel8.setText(JR_lit("Left:"));
        jtemp7 = CommonPhoneStrings_getInstance();
        this.heightReductionTextField1.setText(jtemp7.ZERO);
        jPanel2Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(jPanel2Layout.createSequentialGroup().addContainerGap().addComponent(this.jLabel8).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.widthReductionTextField1, GroupLayout_PREFERRED_SIZE, 41, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel5).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.widthReductionTextField, GroupLayout_PREFERRED_SIZE, 41, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel7).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.heightReductionTextField1, GroupLayout_PREFERRED_SIZE, 46, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel6).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.heightReductionTextField, GroupLayout_PREFERRED_SIZE, 46, GroupLayout_PREFERRED_SIZE).addContainerGap(140, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(GroupLayout_Alignment.TRAILING, jPanel2Layout.createSequentialGroup().addGap(0, 16, (Short_jclinit(), Short_MAX_VALUE)).addGroup(jPanel2Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(jPanel2Layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel6).addComponent(this.heightReductionTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addGroup(jPanel2Layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel8).addComponent(this.widthReductionTextField1, GroupLayout_PREFERRED_SIZE, 22, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel7).addComponent(this.heightReductionTextField1, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addGroup(jPanel2Layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel5).addComponent(this.widthReductionTextField, GroupLayout_PREFERRED_SIZE, 22, GroupLayout_PREFERRED_SIZE)))));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).addGap(78, 78, 78)).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.jPanel1, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jLabel4).addGroup(layout.createSequentialGroup().addComponent(this.writeOverOriginalJCheckBox).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.generateJButton))).addGap(0, 0, (Short_jclinit(), Short_MAX_VALUE)))).addContainerGap()));
        
        
        
        
        
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jPanel2, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.generateJButton).addComponent(this.writeOverOriginalJCheckBox)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel4).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
   }
   void writeOverOriginalJCheckBoxActionPerformed(ActionEvent evt)
   {
   }
   void generateJButtonActionPerformed(ActionEvent evt)
   {
        this.process();
   }
   void widthReductionTextFieldActionPerformed(ActionEvent evt)
   {
   }
   void widthReductionTextField1ActionPerformed(ActionEvent evt)
   {
   }
   virtual ImageProcessorInput getImageProcessorInput()
   {
        return this.imageProcessorInput;
   }
   virtual void setImageProcessorInput(ImageProcessorInput imageProcessorInput)
   {
        this.imageProcessorInput = imageProcessorInput;
   }
   virtual void visit(BufferedImage generatedBufferedImage, JString name, int index)
   {
      StringMaker jtemp68;
      StringMaker jtemp69;
      StringMaker jtemp70;
      StringMaker jtemp71;
      StringMaker jtemp72;
      StringMaker jtemp73;
      StringMaker jtemp74;
      StringMaker jtemp75;
      StringMaker jtemp76;
      StringMaker jtemp77;
      StringUtil jtemp78;
        File file;
        bool isWritten;
        this.logUtil.putF(this.commonStrings.VISIT, this, this.commonStrings.VISIT);
        this.result = generatedBufferedImage;
        
        this.getParent().repaint();
        file = this.imageProcessorInput.getFiles()[index];
        if (!this.writeOverOriginalJCheckBox.isSelected()) {
            JString filePath;
            int extensionIndex;
            filePath = file.getAbsolutePath();
            extensionIndex = filePath.indexOf_1(this.imageStrings.PNG_EXTENSION);
            jtemp72 = (StringMaker { }).jinit_StringMaker_0();
            jtemp71 = jtemp72.append(filePath.substring_2(0, extensionIndex));
            jtemp70 = jtemp71.append(this.commonSeps.UNDERSCORE);
            jtemp69 = jtemp70.append(name);
            jtemp68 = jtemp69.append(this.imageStrings.PNG_EXTENSION);
            filePath = jtemp68.toString();
            file = (File { }).jinit_File_1(filePath);
        }
        isWritten = ImageIO_write(((RenderedImage)(this.result)), this.imageStrings.PNG, file);
        jtemp78 = StringUtil_getInstance();
        jtemp77 = (StringMaker { }).jinit_StringMaker_0();
        jtemp76 = jtemp77.append(JR_lit("File: "));
        jtemp75 = jtemp76.append(jtemp78.toString1(file));
        jtemp74 = jtemp75.append(JR_lit(" Wrote: "));
        jtemp73 = jtemp74.appendboolean(isWritten);
        this.logUtil.putF(jtemp73.toString(), this, this.commonStrings.RUN);
   }
};


void CanvasImageJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


