// Action Bar description file :ROI_extraction
run("Action Bar","/plugins/ActionBar/ROI_extraction.ijm");
exit();

<line>
<button> 1 line 1
label=Donor_channel
icon=FRET/Donor.png

arg=<macro>

// User selected directory for saving
directory = getDir("Choose a Directory");
directory_d = directory + "Donor" + File.separator;
File.makeDirectory(directory_d);
save_path_d = directory_d + ".tif";
save_path_else = directory_d + ".tif";

// Parameters for slicing loop
orig_image = getTitle();
counter = 0;
slice = nSlices;
print(nSlices);
Info = getInfo("log");  
thous = substring(Info, 0, 1);
close("log");
range_ind = 1000;
img_counter = 0;

// Saving ROIs
roiManager("Save", directory + orig_image + "_ROI_set.zip"); //saves ROIs as ZIP, can be opened via ROI manager
//save image with drawn ROIs as png
roiManager("Show All with labels");
run("From ROI Manager");
saveAs("PNG", directory + "pic_cells.png");
run("Select None");

//// Loops for slicing, splitting and saving as single images
if (nSlices > 2000) { // If stack has more than 2000 images
	for (i = 1; i <= thous*1000; i+=1000) {
		// Slicing in 1000 images per stack
		run("Duplicate...", "duplicate range=i-range_ind");
		range_ind = range_ind+1000;
		counter++;
		window_name = "Slice_" + counter;
		rename(window_name);
		// Splitting and saving single images into directory
		selectWindow(window_name);
		run("Image Sequence... ", "format=TIFF use save=save_path_d");
		close();
		selectWindow(orig_image);
		} 
	// This part slices the rest images of a stack (<1000)		
	thous_int= parseInt(thous);
	thous_int_new = thous_int+1;
	last = thous_int*1000 +1;
	run("Duplicate...", "duplicate range=last-slice");
	rename("Slice_" +thous_int_new);
	selectWindow(orig_image);
	close();
	run("Image Sequence... ", "format=TIFF use save=save_path_d");
	run("Close All"); }
else { // If stack has less than 2000 images
	run("Image Sequence... ", "format=TIFF name=Image save=save_path_d");
	run("Close All");
}
</macro>

<button> 2 line 1
label=Acceptor_channel
icon=FRET/Acceptor.png
arg=<macro>

// User selected directory for saving
directory = getDir("Choose a Directory");
directory_a = directory + "Acceptor" + File.separator;
File.makeDirectory(directory_a);
save_path_a = directory_a + ".tif";
save_path_else = directory_a + ".tif";

// Parameters for slicing loop
orig_image = getTitle();
counter = 0;
slice = nSlices;
print(nSlices);
Info = getInfo("log");  
thous = substring(Info, 0, 1);
close("log");
range_ind = 1000;
img_counter = 0;

// Saving ROIs
roiManager("Save", directory + orig_image + "_ROI_set.zip"); //saves ROIs as ZIP, can be opened via ROI manager
//save image with drawn ROIs as png
roiManager("Show All with labels");
run("From ROI Manager");
saveAs("PNG", directory + "pic_cells.png");
run("Select None");

//// Loops for slicing, splitting and saving as single images
if (nSlices > 2000) { // If stack has more than 2000 images
	for (i = 1; i <= thous*1000; i+=1000) {
		// Slicing in 1000 images per stack
		run("Duplicate...", "duplicate range=i-range_ind");
		range_ind = range_ind+1000;
		counter++;
		window_name = "Slice_" + counter;
		rename(window_name);
		// Splitting and saving single images into directory
		selectWindow(window_name);
		run("Image Sequence... ", "format=TIFF use save=save_path_a");
		close();
		selectWindow(orig_image);
		} 
	// This part slices the rest images of a stack (<1000)		
	thous_int= parseInt(thous);
	thous_int_new = thous_int+1;
	last = thous_int*1000 +1;
	run("Duplicate...", "duplicate range=last-slice");
	rename("Slice_" +thous_int_new);
	selectWindow(orig_image);
	close();
	run("Image Sequence... ", "format=TIFF use save=save_path_a");
	run("Close All"); }
else { // If stack has less than 2000 images
	run("Image Sequence... ", "format=TIFF name=Image save=save_path_a");
	run("Close All");
}
</macro>

<button> 3 line 1
label=Cy3_channel
icon=FRET/Cy3.png
arg=<macro>

// User selected directory for saving
directory = getDir("Choose a Directory");
directory_cy = directory + "Cy3_channel" + File.separator;
File.makeDirectory(directory_cy);
save_path_cy = directory_cy + ".tif";
save_path_else = directory_cy + ".tif";

// Parameters for slicing loop
orig_image = getTitle();
counter = 0;
slice = nSlices;
print(nSlices);
Info = getInfo("log");  
thous = substring(Info, 0, 1);
close("log");
range_ind = 1000;
img_counter = 0;

// Saving ROIs
roiManager("Save", directory + orig_image + "_ROI_set.zip"); //saves ROIs as ZIP, can be opened via ROI manager
//save image with drawn ROIs as png
roiManager("Show All with labels");
run("From ROI Manager");
saveAs("PNG", directory + "pic_cells.png");
run("Select None");

//// Loops for slicing, splitting and saving as single images
if (nSlices > 2000) { // If stack has more than 2000 images
	for (i = 1; i <= thous*1000; i+=1000) {
		// Slicing in 1000 images per stack
		run("Duplicate...", "duplicate range=i-range_ind");
		range_ind = range_ind+1000;
		counter++;
		window_name = "Slice_" + counter;
		rename(window_name);
		// Splitting and saving single images into directory
		selectWindow(window_name);
		run("Image Sequence... ", "format=TIFF use save=save_path_cy");
		close();
		selectWindow(orig_image);
		} 
	// This part slices the rest images of a stack (<1000)		
	thous_int= parseInt(thous);
	thous_int_new = thous_int+1;
	last = thous_int*1000 +1;
	run("Duplicate...", "duplicate range=last-slice");
	rename("Slice_" +thous_int_new);
	selectWindow(orig_image);
	close();
	run("Image Sequence... ", "format=TIFF use save=save_path_cy");
	run("Close All"); }
else { // If stack has less than 2000 images
	run("Image Sequence... ", "format=TIFF name=Image save=save_path_cy");
	run("Close All");
}
</macro>

</line>

//line 2
<line>
<button> 1 line 2
label=Save_rois
icon=FRET/ROIs.png
arg=<macro> //save ROIs in Image directory 
ImageTitle = getTitle();
directory_roi = getDir("Choose a Directory");
roiManager("Save", directory_roi + ImageTitle + "_ROI_set.zip"); //saves ROIs as ZIP, can be opened via ROI manager
//save image with drawn ROIs as png
roiManager("Show All with labels");
run("From ROI Manager");
saveAs("PNG", directory_roi + "pic_cells.png");
roiManager("delete");
</macro>

<button> 2 line 2
label=Intensity_direct_exc
icon=FRET/Results_direxc.png
arg=<macro>
directory = getDir("Choose a Directory");
numROIs = roiManager("count");
for(i=0; i<numROIs;i+=1) {// loop through ROIs
	roiManager("Select", i);
	roiManager("Measure");//extract intensity value for every roi and put into results table
}
saveAs("Results", directory + "RawData_direct_excitation.csv");
selectWindow("Results"); 
run("Close");
</macro>

<button> 3 line 2
label=Close all
icon=FRET/Close_all.png
arg=<macro>
list = getList("window.titles");
     for (i=0; i<list.length; i++){
     winame = list[i];
     selectWindow(winame);
     run("Close");
     }
</macro>
</line>
// end of file
