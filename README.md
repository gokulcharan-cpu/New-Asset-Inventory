# New Asset Inventory

Scan a laptop box label with a phone. Serial number, part number and MAC are read from the barcodes; the model is read from the printed text when its barcode cannot be read. Everything goes into one shared list that can be previewed and downloaded as Excel.

## Update an existing site (do these in order)
1. **Database first.** Supabase > SQL Editor > New query > paste `update.sql` > Run.
2. **Then the page.** Replace `index.html` in your GitHub repository with the new one (it already has your Supabase URL and key):
   - GitHub > your repository > click `index.html` > pencil icon (Edit) > select all, paste the new contents > Commit changes. Or in VS Code replace the file and run `git add .`, `git commit -m "scan all details"`, `git push`.
3. Wait about a minute, then reload the site on the phone (close the tab and reopen if it still looks old).

Do the database step before the page. If the page goes live first, adding assets shows "The database needs the update" until `update.sql` is run.

## Using it
- **Live scan:** allow the camera, point at the label and move slowly along the barcodes. Serial, Model, Part no and MAC tick as each is read, and the camera stops when all four are found.
- **Take photo:** one clear, flat, well-lit photo of the label. Fields are filled from the barcodes first, then the printed text.
- **Orange fields** were read from printed text and can contain mistakes (for example S read as 5). Compare them with the label before adding.
- **Read model from label text** can be tapped again, for example after a live scan.
- The QR code on many boxes is only a shop or support link. It carries no asset details, so the page ignores it.

## Notes
- The first time text reading runs, the phone downloads about 10 MB, so it is slower. After that it is faster.
- Anyone with the site link can view the list and add assets. Edits and deletes are done in Supabase (Table Editor > assets).
